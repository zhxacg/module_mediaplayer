# 指定外部模糊字典
-obfuscationdictionary proguard-rules-dict-mini.txt
# 指定class模糊字典
-classobfuscationdictionary proguard-rules-dict-mini.txt
# 指定package模糊字典
-packageobfuscationdictionary proguard-rules-dict-mini.txt

# 保护泛型
-keepattributes Signature

# 保护注解
-keepattributes *Annotation*,InnerClasses,EnclosingMethod
#-keep @interface * {
#    *;
#}


-keep class lib.kalu.mediaplayer.core.component.** {
     public <methods>;
}


# PlayerSDK
-keep class lib.kalu.mediaplayer.PlayerSDK {
    # 保护所有静态变量名
    static <fields>;
    # 保护所有方法
    <methods>;
}

# PlayerType
-keep @interface lib.kalu.mediaplayer.bean.type.PlayerType {
    *;
}
-keep @interface lib.kalu.mediaplayer.bean.type.PlayerType$* {
    *;
}

-keep class lib.kalu.mediaplayer.PlayerSDK$* {
    # 保护内部类的所有方法
    <methods>;
}

# bean
-keep class lib.kalu.mediaplayer.bean.** {
    public <methods>;
}
-keep class lib.kalu.mediaplayer.bean.**$** {
    public <methods>;
}

# proxy
-keep class lib.kalu.mediaplayer.proxy.Proxy {
    public <methods>;
}
-keep class lib.kalu.mediaplayer.proxy.Proxy$Builder {
    public <methods>;
}
-keep class lib.kalu.mediaplayer.proxy.ProxyUrl {
    public <methods>;
}
-keep class lib.kalu.mediaplayer.proxy.ProxyRetry {
    public <methods>;
}
-keep class lib.kalu.mediaplayer.proxy.ProxyTrack {
    public <methods>;
}
-keep class lib.kalu.mediaplayer.buried.PlayBuried {
    public <methods>;
}

# listener
-keep class lib.kalu.mediaplayer.listener.** {
    public <fields>;
    public <methods>;
}

# util
-keep class lib.kalu.mediaplayer.util.UdpUtil {
    public <methods>;
}
-keep class lib.kalu.mediaplayer.util.NetworkUtil {
    public <methods>;
}
-keep class lib.kalu.mediaplayer.util.LogUtil {
    public <methods>;
}

# test
-keep class lib.kalu.mediaplayer.test.TestActivity {
    public <fields>;
    public <methods>;
}

# view
-keep class lib.kalu.mediaplayer.PlayerLayout {
    public <methods>;
}
-keep class lib.kalu.mediaplayer.PlayerView{
    public <methods>;
}

# renderers
-keep class lib.kalu.mediax.renderers.**{
    public <methods>;
}