;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles

(defclass OpenGLProcessor (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(defun OpenGLProcessor.jnew_0 ()
  (let ((this (make-instance 'OpenGLProcessor)))
    (OpenGLProcessor.jinit_0 this)
    this))

(defun OpenGLProcessor.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this OpenGLProcessor) l_gl)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "OpenGLProcessor" "org.allbinary.graphics.opengles")

