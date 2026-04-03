蓝牙功能模块介绍

1.导入蓝牙库 implementation 'com.fjdynamics.app.fjblelib:fjblelib:1.0.0'、


********************************************************
2.蓝牙初始化,配置基础参数日志，连接时间，服务ID，最大连接数等 在（App.java中定义）
    public static void initBle(@NonNull Context context) {
        Ble.options()
                .setLogTAG("BleLog")
                .setLogBleEnable(true)
                .setThrowBleException(true)
                .setAutoConnect(true)
                .setIgnoreRepeat(true)
                .setConnectTimeout(10 * 1000)
                .setMaxConnectNum(1)
                .setScanPeriod(15 * 1000)
                .setUuidService(UUID.fromString(BLEManager.SERVICE_UUID))
                .setUuidWriteCha(UUID.fromString(BLEManager.WRITE_UUID))
                .setUuidReadCha(UUID.fromString(BLEManager.READ_UUID))
                .setUuidNotifyDesc(UUID.fromString(BLEManager.NOTIFY_UUID))
                .setFactory(new BleFactory() {
                    @Override
                    public BleDevice create(String address, String name) {
                        return super.create(address, name);
                    }
                }).setBleWrapperCallback(BleMgr.getInstance(sContext).getBleWrapperCallback())
                .create(context, new Ble.InitCallback() {
                    @Override
                    public void success() {
                        LogUtil.e(TAG, "BleLog initBle success   " );
                        if(!Ble.getInstance().isBleEnable()){
                            Ble.getInstance().turnOnBlueToothNo();
                        }
                        Ble.getInstance().startScan(BleMgr.getInstance(sContext).getScanCallback());
                    }
                    @Override
                    public void failed(int i) {
                        LogUtil.e(TAG, "BleLog  initBle failed  + status " + i);
                    }
                });
    }


********************************************************
3.BleMgr单列提供业务上的一系列接口（扫描回调，连接回调，数据写入，读取回调等，控制蓝牙灯显，获取电量，版本号，）
位置：com.fjdynamics.sweeprobot.module.ble.BleMgr
接收到的蓝牙原始数据，
通过bleMessageCallback.bleMessageArrive(characteristic.getValue()) 进行数据分发
    //蓝牙操作所有回调
    private BleWrapperCallback bleWrapperCallback = new BleWrapperCallback<BleDevice>() {
        @Override
        public void onNotifyFailed(BleDevice bleDevice, int i) {
        }
        @Override
        public void onChanged(BleDevice device, BluetoothGattCharacteristic characteristic) {
            super.onChanged(device, characteristic);
            //todo 1.解析数据 2.判断是否处理解析后的数据
            String bleDataHex = ProtocolUtils.bytesToHex(characteristic.getValue());
            LogUtil.d(TAG, " 接收到的数据 data = " + bleDataHex);
            try {
                if (bleMessageCallback != null) {
                    if (!checkBleData(characteristic.getValue())) {
                        LogUtil.e(TAG, " ble data invoke");
                        return;
                    }
                    LogUtil.d(TAG, "ble 数据分发");
                    bleMessageCallback.bleMessageArrive(characteristic.getValue());
                }
            } catch (Exception e) {
                e.printStackTrace();
                LogUtil.e(TAG, e);
            }
        }
    };

******************************************************************
4.BleProtocol，进行协议解析，拆分，针对不同事件，进行分包（运动控制，灯控，吸地拖地控制等按键事件，蓝牙上电时间，蓝牙版本号，BLE当前的灯显示状态）

******************************************************************
5.BleVcuMessageAnalyze类 处理运动控制相关指令
1.校验当前车机状态，是否允许处理运动指令
2.更新按键对应的功能下，灯控应该显示的状态
3.向蓝牙回包
4.通过viewModel，控制机器作业


6.BleSensorMessageAnalyze 处理吸地，拖地相关指令

1.先更新当前switch开关的按键值
2.检测当前车机状态是否允许控制吸地拖地灯
3.如果允许，将灯的显示状态，同步到按键的状态
4.向蓝牙回包
5.通过viewModel，控制机器作业