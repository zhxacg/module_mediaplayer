package lib.kalu.mediaplayer.core.render;

import android.content.Context;
import lib.kalu.mediaplayer.core.render.surface.VideoSurfaceView;
import lib.kalu.mediaplayer.core.render.glsurface.VideoGLSurfaceView;
import lib.kalu.mediaplayer.core.render.texture.VideoTextureView;

import lib.kalu.mediaplayer.core.render.glsurface.VideoGLSurfaceFactory;
import lib.kalu.mediaplayer.core.render.surface.VideoSurfaceFactory;
import lib.kalu.mediaplayer.core.render.texture.VideoTextureFactory;
import lib.kalu.mediaplayer.bean.type.PlayerType;


public final class VideoRenderFactoryManager {

    public static boolean matches(VideoRenderApi render, @PlayerType.RenderType int type) {
        if (type == PlayerType.RenderType.TEXTURE_VIEW) {
            return render instanceof VideoTextureView;
        }
        if (type == PlayerType.RenderType.GL_SURFACE_VIEW) {
            return render instanceof VideoGLSurfaceView;
        }
        return render instanceof VideoSurfaceView;
    }

    public static VideoRenderApi createRender(Context context, @PlayerType.RenderType int type) {
        // TextureView
        if (type == PlayerType.RenderType.TEXTURE_VIEW) {
            return VideoTextureFactory.build().create(context);
        }
        // GLSurfaceView
        else if (type == PlayerType.RenderType.GL_SURFACE_VIEW) {
            return VideoGLSurfaceFactory.build().create(context);
        }
        // SurfaceView
        else {
            return VideoSurfaceFactory.build().create(context);
        }
    }
}
