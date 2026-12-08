;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.image.opengles

(defclass OpenGLESGL10Image (OpenGLESImage)
  ((f_textureVertexFloatBuffer :initform nil)
   (f_realOpenGLESImageDraw :initform nil)
   (f_openGLESImageDraw :initform nil)))

    
(defun OpenGLESGL10Image.jnew_3 (l_image l_bitmapFactory l_textureFactory)
  (let ((this (make-instance 'OpenGLESGL10Image)))
    (OpenGLESGL10Image.jinit_3 this l_image l_bitmapFactory l_textureFactory)
    this))

(defun OpenGLESGL10Image.jinit_3 (this l_image l_bitmapFactory l_textureFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "OpenGLESImage" 3 this l_image l_bitmapFactory l_textureFactory)
    (setf (slot-value this 'f_textureVertexFloatBuffer) (jm_asFloatBuffer_0 (jm_order_1 (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) (ByteOrder.jm_nativeOrder_0))))
    (setf (slot-value this 'f_realOpenGLESImageDraw) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_opengles_OpenGLESGL10Image_1))) (setf (slot-value janon 'f_glUtil) (GLUtil.jm_getInstance_0)) (setf (slot-value janon 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0)) (setf (slot-value janon 'f_textureVertexFloatBuffer) (slot-value (JR.enclosing this 'OpenGLESGL10Image) 'f_textureVertexFloatBuffer)) (setf (slot-value janon 'f_regionTextureRectangleFloatArray) (JR.tagArray "F" (JR.newArray 0.0 8))) (setf (slot-value janon 'f_regionTextureVertexFloatBuffer) (jm_asFloatBuffer_0 (jm_order_1 (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) (ByteOrder.jm_nativeOrder_0)))) (setf (slot-value janon 'f_regionRectangleFloatArray) (vector 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)) (setf (slot-value janon 'f_regionRectangleVertexFloatBuffer) (jm_asFloatBuffer_0 (jm_order_1 (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 3))) (ByteOrder.jm_nativeOrder_0)))) (setf (slot-value janon 'f_openGLESImageProperties) (slot-value (JR.enclosing this 'OpenGLESGL10Image) 'f_openGLESImageProperties)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_gl l_viewHeight l_x_src l_y_src l_width l_height l_x l_y l_z) (let ((JR.anonymousSelf janonSelf)) 
  (let (l_imageWidth l_imageHeight l_u_center l_v_center l_imageProcessor)
    (cl-block jreturn
            (setf l_imageWidth (jm_getWidth_0 (JR.enclosing this 'OpenGLESGL10Image)))
            (setf l_imageHeight (jm_getHeight_0 (JR.enclosing this 'OpenGLESGL10Image)))
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7) (float l_viewHeight))
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 1) (JR.i32 (- (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7) l_height)))
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 3) l_width)
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 4) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 1))
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 9) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 3))
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 10) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7))
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 0) (JR.idiv l_x_src l_imageWidth))
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 1) (JR.idiv (JR.i32 (+ l_y_src l_height)) l_imageHeight))
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 2) (JR.idiv (JR.i32 (+ l_x_src l_width)) l_imageWidth))
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 3) (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 1))
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 4) (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 0))
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 5) (JR.idiv l_y_src l_imageHeight))
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 6) (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 2))
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 7) (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 5))
            (setf l_u_center (/ (JR.i32 (+ (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 0) (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 2))) 2.0))
            (setf l_v_center (/ (JR.i32 (+ (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 5) (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 1))) 2.0))
            (jm_rotateUVs_4 (JR.lexicalField this 'f_glUtil) (JR.lexicalField this 'f_regionTextureRectangleFloatArray) (float (JR.i32 (- (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_angle)))) l_u_center l_v_center)
            (jm_glPushMatrix_0 l_gl)
            (setf l_imageProcessor (slot-value (JR.enclosing this 'OpenGLESGL10Image) 'f_imageProcessor))
            (jm_translate_4 (slot-value (JR.enclosing this 'OpenGLESGL10Image) 'f_openGLESImageTranslate) l_gl (JR.enclosing this (quote OpenGLESGL10Image)) (float l_x) (float (JR.i32 (- l_y))))
            (jm_scale_3 l_imageProcessor l_gl (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_scaleX) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_scaleY))
            (jm_colorMask_5 l_imageProcessor l_gl (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_redf) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_greenf) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_bluef) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_alphaf))
            (jm_translate2_2 (slot-value (JR.enclosing this 'OpenGLESGL10Image) 'f_openGLESImageTranslate) l_gl (JR.enclosing this (quote OpenGLESGL10Image)))
            (jm_put_1 (JR.lexicalField this 'f_regionRectangleVertexFloatBuffer) (JR.lexicalField this 'f_regionRectangleFloatArray))
            (jm_position_2 (JR.lexicalField this 'f_glUtil) (JR.lexicalField this 'f_regionRectangleVertexFloatBuffer) 0)
            (jm_glVertexPointer_4 l_gl 3 (GL10.jstatic_GL_FLOAT) 0 (JR.lexicalField this 'f_regionRectangleVertexFloatBuffer))
            (jm_glEnableClientState_1 l_gl (GL10.jstatic_GL_VERTEX_ARRAY))
            (jm_glEnable_1 l_gl (GL10.jstatic_GL_TEXTURE_2D))
            (jm_glBindTexture_2 l_gl (GL10.jstatic_GL_TEXTURE_2D) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_textureID))
            (jm_glEnableClientState_1 l_gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (jm_put_1 (JR.lexicalField this 'f_regionTextureVertexFloatBuffer) (JR.lexicalField this 'f_regionTextureRectangleFloatArray))
            (jm_position_2 (JR.lexicalField this 'f_glUtil) (JR.lexicalField this 'f_regionTextureVertexFloatBuffer) 0)
            (jm_glTexCoordPointer_4 l_gl 2 (GL10.jstatic_GL_FLOAT) 0 (JR.lexicalField this 'f_regionTextureVertexFloatBuffer))
            (jm_glDrawArrays_3 l_gl (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
            (jm_glDisableClientState_1 l_gl (GL10.jstatic_GL_VERTEX_ARRAY))
            (jm_glDisableClientState_1 l_gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (jm_glDisable_1 l_gl (GL10.jstatic_GL_TEXTURE_2D))
            (jm_glPopMatrix_0 l_gl))))) (lambda (janonSelf l_gl l_x l_y l_z) (let ((JR.anonymousSelf janonSelf)) 
  (let (l_width l_height l_imageProcessor)
    (cl-block jreturn
            (setf l_width (jm_getWidth_0 (JR.enclosing this 'OpenGLESGL10Image)))
            (setf l_height (jm_getHeight_0 (JR.enclosing this 'OpenGLESGL10Image)))
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7) (float (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfoSingleton))))
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 1) (JR.i32 (- (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7) l_height)))
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 3) (float l_width))
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 4) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 1))
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 9) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 3))
            (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 10) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7))
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 0) 0.0)
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 1) 1.0)
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 2) 1.0)
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 3) 1.0)
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 4) 0.0)
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 5) 0.0)
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 6) 1.0)
            (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 7) 0.0)
            (jm_glPushMatrix_0 l_gl)
            (jm_translate_4 (slot-value (JR.enclosing this 'OpenGLESGL10Image) 'f_openGLESImageTranslate) l_gl (JR.enclosing this (quote OpenGLESGL10Image)) (float l_x) (float (JR.i32 (- l_y))))
            (setf l_imageProcessor (slot-value (JR.enclosing this 'OpenGLESGL10Image) 'f_imageProcessor))
            (jm_scale_3 l_imageProcessor l_gl (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_scaleX) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_scaleY))
            (jm_colorMask_5 l_imageProcessor l_gl (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_redf) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_greenf) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_bluef) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_alphaf))
            (jm_translate2_2 (slot-value (JR.enclosing this 'OpenGLESGL10Image) 'f_openGLESImageTranslate) l_gl (JR.enclosing this (quote OpenGLESGL10Image)))
            (jm_put_1 (JR.lexicalField this 'f_regionRectangleVertexFloatBuffer) (JR.lexicalField this 'f_regionRectangleFloatArray))
            (jm_position_2 (JR.lexicalField this 'f_glUtil) (JR.lexicalField this 'f_regionRectangleVertexFloatBuffer) 0)
            (jm_glVertexPointer_4 l_gl 3 (GL10.jstatic_GL_FLOAT) 0 (JR.lexicalField this 'f_regionRectangleVertexFloatBuffer))
            (jm_glEnableClientState_1 l_gl (GL10.jstatic_GL_VERTEX_ARRAY))
            (jm_glEnable_1 l_gl (GL10.jstatic_GL_TEXTURE_2D))
            (jm_glBindTexture_2 l_gl (GL10.jstatic_GL_TEXTURE_2D) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_textureID))
            (jm_glEnableClientState_1 l_gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (jm_rotateUVs_4 (JR.lexicalField this 'f_glUtil) (JR.lexicalField this 'f_regionTextureRectangleFloatArray) (float (JR.i32 (- (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_angle)))) 0.5 0.5)
            (jm_position_2 (JR.lexicalField this 'f_glUtil) (JR.lexicalField this 'f_textureVertexFloatBuffer) 0)
            (jm_put_1 (JR.lexicalField this 'f_textureVertexFloatBuffer) (JR.lexicalField this 'f_regionTextureRectangleFloatArray))
            (jm_position_2 (JR.lexicalField this 'f_glUtil) (JR.lexicalField this 'f_textureVertexFloatBuffer) 0)
            (jm_glTexCoordPointer_4 l_gl 2 (GL10.jstatic_GL_FLOAT) 0 (JR.lexicalField this 'f_textureVertexFloatBuffer))
            (jm_glDrawArrays_3 l_gl (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
            (jm_glDisableClientState_1 l_gl (GL10.jstatic_GL_VERTEX_ARRAY))
            (jm_glDisableClientState_1 l_gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
            (jm_glDisable_1 l_gl (GL10.jstatic_GL_TEXTURE_2D))
            (jm_glPopMatrix_0 l_gl))))))) (JR.superInit "OpenGLESImageDraw" 0 janon ) janon))
    (setf (slot-value this 'f_openGLESImageDraw) (OpenGLESImageDraw.jm_getInstance_0)) nil)
        (jm_initVertices_0 this)))
  this)

    
(unless (fboundp 'jm_initVertices_0) (cl-defgeneric jm_initVertices_0 (this)))
(cl-defmethod jm_initVertices_0 ((this OpenGLESGL10Image))
  (let ()
    (cl-block jreturn
        (jm_put_1 (JR.lexicalField this 'f_textureVertexFloatBuffer) 0.0)
        (jm_put_1 (JR.lexicalField this 'f_textureVertexFloatBuffer) 1.0)
        (jm_put_1 (JR.lexicalField this 'f_textureVertexFloatBuffer) 1.0)
        (jm_put_1 (JR.lexicalField this 'f_textureVertexFloatBuffer) 1.0)
        (jm_put_1 (JR.lexicalField this 'f_textureVertexFloatBuffer) 0.0)
        (jm_put_1 (JR.lexicalField this 'f_textureVertexFloatBuffer) 0.0)
        (jm_put_1 (JR.lexicalField this 'f_textureVertexFloatBuffer) 1.0)
        (jm_put_1 (JR.lexicalField this 'f_textureVertexFloatBuffer) 0.0)
        (jm_rewind_0 (JR.lexicalField this 'f_textureVertexFloatBuffer)))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this OpenGLESGL10Image) l_gl)
  (let (l_gl10)
    (cl-block jreturn
        (setf l_gl10 l_gl)
        (if (JR.superCall (quote OpenGLESImage) (function jm_initTexture_1) this l_gl10)
            (progn
            (jm_load_6 (JR.lexicalField this 'f_textureFactory) l_gl10 (GL10.jstatic_GL_TEXTURE_2D) 0 this 0 t)
            (jm_glDisable_1 l_gl10 (GL10.jstatic_GL_TEXTURE_2D))
            (setf (JR.lexicalField this 'f_openGLESImageDraw) (JR.lexicalField this 'f_realOpenGLESImageDraw))
            (jm_logError_2 (OpenGLLogUtil.jm_getInstance_0) l_gl10 this))))))

    
(unless (fboundp 'jm_drawRegion_9) (cl-defgeneric jm_drawRegion_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_drawRegion_9 ((this OpenGLESGL10Image) l_gl l_viewHeight l_x_src l_y_src l_width l_height l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (jm_drawRegion_9 (JR.lexicalField this 'f_openGLESImageDraw) l_gl l_viewHeight l_x_src l_y_src l_width l_height l_x l_y l_z))))

    
(unless (fboundp 'jm_draw_4) (cl-defgeneric jm_draw_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_draw_4 ((this OpenGLESGL10Image) l_gl l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (jm_draw_4 (JR.lexicalField this 'f_openGLESImageDraw) l_gl l_x l_y l_z))))
(JR.inheritStatics "OpenGLESGL10Image" "OpenGLESImage")


(JR.classPackage "OpenGLESGL10Image" "org.allbinary.image.opengles")

(defclass JAnonymous_org_allbinary_image_opengles_OpenGLESGL10Image_1 (OpenGLESImageDraw) ((jcallbacks :initform []) (f_glUtil :initform nil) (f_displayInfoSingleton :initform nil) (f_textureVertexFloatBuffer :initform nil) (f_regionTextureRectangleFloatArray :initform nil) (f_regionTextureVertexFloatBuffer :initform nil) (f_regionRectangleFloatArray :initform nil) (f_regionRectangleVertexFloatBuffer :initform nil) (f_openGLESImageProperties :initform nil)))
(JR.defmethod jm_drawRegion_9 ((this JAnonymous_org_allbinary_image_opengles_OpenGLESGL10Image_1) l_gl l_viewHeight l_x_src l_y_src l_width l_height l_x l_y l_z) (funcall (aref (slot-value this 'jcallbacks) 0) this l_gl l_viewHeight l_x_src l_y_src l_width l_height l_x l_y l_z))

(JR.defmethod jm_draw_4 ((this JAnonymous_org_allbinary_image_opengles_OpenGLESGL10Image_1) l_gl l_x l_y l_z) (funcall (aref (slot-value this 'jcallbacks) 1) this l_gl l_x l_y l_z))

