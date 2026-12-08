;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles.shader

(defclass OpenGLObject3dProcessor (JObject)
  ((f_commonStrings :initform nil)))

(defun OpenGLObject3dProcessor.jnew_0 ()
  (let ((this (make-instance 'OpenGLObject3dProcessor)))
    (OpenGLObject3dProcessor.jinit_0 this)
    this))

(defun OpenGLObject3dProcessor.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this OpenGLObject3dProcessor) l_gl l_object3d)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this OpenGLObject3dProcessor) l_gl l_object3d l_index)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "OpenGLObject3dProcessor" "org.allbinary.graphics.opengles.shader")

