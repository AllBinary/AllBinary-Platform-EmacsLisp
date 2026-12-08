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

;Many devices don't support this even though it is supposed to
(defclass OpenGLESGL11ExtImage (OpenGLESImage)
  ((f_logUtil :initform nil)
   (f_a :initform 0)
   (f_rectangle :initform nil)))

    
(defun OpenGLESGL11ExtImage.jnew_3 (l_image l_bitmapFactory l_textureFactory)
  (let ((this (make-instance 'OpenGLESGL11ExtImage)))
    (OpenGLESGL11ExtImage.jinit_3 this l_image l_bitmapFactory l_textureFactory)
    this))

(defun OpenGLESGL11ExtImage.jinit_3 (this l_image l_bitmapFactory l_textureFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "OpenGLESImage" 3 this l_image l_bitmapFactory l_textureFactory)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (jm_onDisplayChangeEvent_1 this (slot-value (DisplayInfoSingleton.jm_getInstance_0) 'f_displayChangeEvent))
        (setf (JR.lexicalField this 'f_rectangle) (vector 0 (jm_getHeight_0 this) (jm_getWidth_0 this) (JR.i32 (- (jm_getHeight_0 this)))))))
  this)

    
(unless (fboundp 'jm_onDisplayChangeEvent_1) (cl-defgeneric jm_onDisplayChangeEvent_1 (this p1)))
(cl-defmethod jm_onDisplayChangeEvent_1 ((this OpenGLESGL11ExtImage) l_displayChangeEvent)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "onResize")
            (setf (JR.lexicalField this 'f_a) (JR.i32 (- (jm_getLastHeight_0 (DisplayInfoSingleton.jm_getInstance_0)) (jm_getHeight_0 this))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onResize" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this OpenGLESGL11ExtImage) l_gl)
  (let (l_gl11)
    (cl-block jreturn
        (jm_onDisplayChangeEvent_1 this (slot-value (DisplayInfoSingleton.jm_getInstance_0) 'f_displayChangeEvent))
        (setf l_gl11 l_gl)
        (if (JR.superCall (quote OpenGLESImage) (function jm_initTexture_1) this l_gl11)
            (progn
            (jm_load_6 (JR.lexicalField this 'f_textureFactory) l_gl11 (GL10.jstatic_GL_TEXTURE_2D) 0 this 0 t)
            (jm_glTexParameteriv_4 l_gl11 (GL10.jstatic_GL_TEXTURE_2D) (GL11Ext.jstatic_GL_TEXTURE_CROP_RECT_OES) (JR.lexicalField this 'f_rectangle) 0)
            (jm_glDisable_1 l_gl11 (GL10.jstatic_GL_TEXTURE_2D))
            (jm_logError_2 (OpenGLLogUtil.jm_getInstance_0) l_gl11 this))))))

    
(unless (fboundp 'jm_draw_4) (cl-defgeneric jm_draw_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_draw_4 ((this OpenGLESGL11ExtImage) l_gl l_x l_y l_z)
  (let (l_gl11Ext)
    (cl-block jreturn
        (jm_glEnable_1 l_gl (GL10.jstatic_GL_TEXTURE_2D))
        (jm_glBindTexture_2 l_gl (GL10.jstatic_GL_TEXTURE_2D) (slot-value (JR.lexicalField this 'f_openGLESImageProperties) 'f_textureID))
        (setf l_gl11Ext l_gl)
        (jm_glDrawTexfOES_5 l_gl11Ext (float l_x) (float (JR.i32 (- (JR.lexicalField this 'f_a) l_y))) (float l_z) (float (jm_getWidth_0 this)) (float (jm_getHeight_0 this)))
        (jm_glDisable_1 l_gl (GL10.jstatic_GL_TEXTURE_2D)))))
(JR.inheritStatics "OpenGLESGL11ExtImage" "OpenGLESImage")


(JR.classPackage "OpenGLESGL11ExtImage" "org.allbinary.image.opengles")

