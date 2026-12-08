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

;This is not actually VBO impl
(defclass OpenGLESGL11VBOImage (OpenGLESImage)
  ((f_glUtil :initform nil)
   (f_textureVertexFloatBuffer :initform nil)
   (f_regionRectangleFloatArray :initform nil)
   (f_regionRectangleVertexFloatBuffer :initform nil)
   (f_regionTextureRectangleFloatArray :initform nil)
   (f_regionTextureVertexFloatBuffer :initform nil)))

    
(defun OpenGLESGL11VBOImage.jnew_3 (l_image l_bitmapFactory l_textureFactory)
  (let ((this (make-instance 'OpenGLESGL11VBOImage)))
    (OpenGLESGL11VBOImage.jinit_3 this l_image l_bitmapFactory l_textureFactory)
    this))

(defun OpenGLESGL11VBOImage.jinit_3 (this l_image l_bitmapFactory l_textureFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "OpenGLESImage" 3 this l_image l_bitmapFactory l_textureFactory)
    (setf (slot-value this 'f_glUtil) (GLUtil.jm_getInstance_0))
    (setf (slot-value this 'f_textureVertexFloatBuffer) (jm_asFloatBuffer_0 (jm_order_1 (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) (ByteOrder.jm_nativeOrder_0))))
    (setf (slot-value this 'f_regionRectangleFloatArray) (vector 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
    (setf (slot-value this 'f_regionRectangleVertexFloatBuffer) (jm_asFloatBuffer_0 (jm_order_1 (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 3))) (ByteOrder.jm_nativeOrder_0))))
    (setf (slot-value this 'f_regionTextureRectangleFloatArray) (JR.tagArray "F" (JR.newArray 0.0 8)))
    (setf (slot-value this 'f_regionTextureVertexFloatBuffer) (jm_asFloatBuffer_0 (jm_order_1 (ByteBuffer.jm_allocateDirect_1 (JR.i32 (* (JR.i32 (* 4 4)) 2))) (ByteOrder.jm_nativeOrder_0)))) nil)
        (jm_initVertices_0 this)
        (jm_put_1 (JR.lexicalField this 'f_regionRectangleVertexFloatBuffer) (FloatBuffer.jm_wrap_1 (JR.lexicalField this 'f_regionRectangleFloatArray)))
        (jm_put_1 (JR.lexicalField this 'f_regionTextureVertexFloatBuffer) (FloatBuffer.jm_wrap_1 (JR.lexicalField this 'f_regionTextureRectangleFloatArray)))))
  this)

    
(unless (fboundp 'jm_initVertices_0) (cl-defgeneric jm_initVertices_0 (this)))
(cl-defmethod jm_initVertices_0 ((this OpenGLESGL11VBOImage))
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
(cl-defmethod jm_set_1 ((this OpenGLESGL11VBOImage) l_gl)
  (let (l_gl10)
    (cl-block jreturn
        (setf l_gl10 l_gl)
        (if (JR.superCall (quote OpenGLESImage) (function jm_initTexture_1) this l_gl10)
            (progn
            (jm_load_6 (JR.lexicalField this 'f_textureFactory) l_gl10 (GL10.jstatic_GL_TEXTURE_2D) 0 this 0 t)
            (jm_glDisable_1 l_gl10 (GL10.jstatic_GL_TEXTURE_2D))
            (jm_logError_2 (OpenGLLogUtil.jm_getInstance_0) l_gl10 this))))))

    
(unless (fboundp 'jm_drawRegion_9) (cl-defgeneric jm_drawRegion_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_drawRegion_9 ((this OpenGLESGL11VBOImage) l_gl l_viewHeight l_x_src l_y_src l_width l_height l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 0) (float l_x))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7) (float (JR.i32 (- l_viewHeight l_y))))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 1) (- (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7) l_height))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 3) (+ (float l_x) l_width))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 4) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 1))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 6) (float l_x))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 9) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 3))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 10) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7))
        (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 0) (/ l_x_src (float (jm_getWidth_0 this))))
        (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 1) (/ (+ l_y_src l_height) (float (jm_getHeight_0 this))))
        (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 2) (/ (+ l_x_src l_width) (float (jm_getWidth_0 this))))
        (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 3) (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 1))
        (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 4) (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 0))
        (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 5) (/ l_y_src (float (jm_getHeight_0 this))))
        (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 6) (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 2))
        (setf (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 7) (aref (JR.lexicalField this 'f_regionTextureRectangleFloatArray) 5))
        (jm_position_2 (JR.lexicalField this 'f_glUtil) (JR.lexicalField this 'f_regionRectangleVertexFloatBuffer) 0)
        (jm_glVertexPointer_4 l_gl 3 (GL10.jstatic_GL_FLOAT) 0 (JR.lexicalField this 'f_regionRectangleVertexFloatBuffer))
        (jm_glEnableClientState_1 l_gl (GL10.jstatic_GL_VERTEX_ARRAY))
        (jm_glEnable_1 l_gl (GL10.jstatic_GL_TEXTURE_2D))
        (jm_glBindTexture_2 l_gl (GL10.jstatic_GL_TEXTURE_2D) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_textureID))
        (jm_glEnableClientState_1 l_gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (jm_position_2 (JR.lexicalField this 'f_glUtil) (JR.lexicalField this 'f_regionTextureVertexFloatBuffer) 0)
        (jm_glTexCoordPointer_4 l_gl 2 (GL10.jstatic_GL_FLOAT) 0 (JR.lexicalField this 'f_regionTextureVertexFloatBuffer))
        (jm_glDrawArrays_3 l_gl (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
        (jm_glDisableClientState_1 l_gl (GL10.jstatic_GL_VERTEX_ARRAY))
        (jm_glDisableClientState_1 l_gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (jm_glDisable_1 l_gl (GL10.jstatic_GL_TEXTURE_2D)))))

    
(unless (fboundp 'jm_draw_4) (cl-defgeneric jm_draw_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_draw_4 ((this OpenGLESGL11VBOImage) l_gl l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 0) (float l_x))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7) (float (JR.i32 (- (jm_getLastHeight_0 (DisplayInfoSingleton.jm_getInstance_0)) l_y))))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 1) (- (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7) (float (jm_getHeight_0 this))))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 3) (float (JR.i32 (+ l_x (jm_getWidth_0 this)))))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 4) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 1))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 6) (float l_x))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 9) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 3))
        (setf (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 10) (aref (JR.lexicalField this 'f_regionRectangleFloatArray) 7))
        (jm_position_2 (JR.lexicalField this 'f_glUtil) (JR.lexicalField this 'f_regionRectangleVertexFloatBuffer) 0)
        (jm_glVertexPointer_4 l_gl 3 (GL10.jstatic_GL_FLOAT) 0 (JR.lexicalField this 'f_regionRectangleVertexFloatBuffer))
        (jm_glEnableClientState_1 l_gl (GL10.jstatic_GL_VERTEX_ARRAY))
        (jm_glEnable_1 l_gl (GL10.jstatic_GL_TEXTURE_2D))
        (jm_glBindTexture_2 l_gl (GL10.jstatic_GL_TEXTURE_2D) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_textureID))
        (jm_glEnableClientState_1 l_gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (jm_position_2 (JR.lexicalField this 'f_glUtil) (JR.lexicalField this 'f_textureVertexFloatBuffer) 0)
        (jm_glTexCoordPointer_4 l_gl 2 (GL10.jstatic_GL_FLOAT) 0 (JR.lexicalField this 'f_textureVertexFloatBuffer))
        (jm_glDrawArrays_3 l_gl (GL10.jstatic_GL_TRIANGLE_STRIP) 0 4)
        (jm_glDisableClientState_1 l_gl (GL10.jstatic_GL_VERTEX_ARRAY))
        (jm_glDisableClientState_1 l_gl (GL10.jstatic_GL_TEXTURE_COORD_ARRAY))
        (jm_glDisable_1 l_gl (GL10.jstatic_GL_TEXTURE_2D)))))
(JR.inheritStatics "OpenGLESGL11VBOImage" "OpenGLESImage")


(JR.classPackage "OpenGLESGL11VBOImage" "org.allbinary.image.opengles")

