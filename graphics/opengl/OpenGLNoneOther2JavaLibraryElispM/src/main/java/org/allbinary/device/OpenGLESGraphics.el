;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.device

(defclass OpenGLESGraphics (Graphics)
  ((f_commonStrings :initform nil)
   (f_gl :initform nil)))

(JR.registerInterfaces (quote OpenGLESGraphics) (quote (OpenGLSurfaceChangedInterface GraphicsInterface )))

    
(defun OpenGLESGraphics.jnew_0 ()
  (let ((this (make-instance 'OpenGLESGraphics)))
    (OpenGLESGraphics.jinit_0 this)
    this))

(defun OpenGLESGraphics.jinit_0 (this)
  (JR.superInit "Graphics" 0 this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gl) (NullGL10.jstatic_NULL_GL10))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_updateGL_1) (cl-defgeneric jm_updateGL_1 (this p1)))
(cl-defmethod jm_updateGL_1 ((this OpenGLESGraphics) l_gl)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this OpenGLESGraphics) l_gl)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this OpenGLESGraphics))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this OpenGLESGraphics))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setOrthoginalMode_0) (cl-defgeneric jm_setOrthoginalMode_0 (this)))
(cl-defmethod jm_setOrthoginalMode_0 ((this OpenGLESGraphics))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setCameraMode_0) (cl-defgeneric jm_setCameraMode_0 (this)))
(cl-defmethod jm_setCameraMode_0 ((this OpenGLESGraphics))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getGl10_0) (cl-defgeneric jm_getGl10_0 (this)))
(cl-defmethod jm_getGl10_0 ((this OpenGLESGraphics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gl)))))

    
(unless (fboundp 'jm_setFontDebug_2) (cl-defgeneric jm_setFontDebug_2 (this p1 p2)))
(cl-defmethod jm_setFontDebug_2 ((this OpenGLESGraphics) l_font l_fontDebug)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "OpenGLESGraphics" "Graphics")
(JR.inheritStatics "OpenGLESGraphics" "OpenGLSurfaceChangedInterface")
(JR.inheritStatics "OpenGLESGraphics" "GraphicsInterface")


(JR.classPackage "OpenGLESGraphics" "org.allbinary.device")

