;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form.item

(defclass ABStringComponent (JObject)
  ())

(defvar ABStringComponent.jcell_NULL_STRING_COMPONENT :jnone)
(defun ABStringComponent.jstatic_NULL_STRING_COMPONENT ()
  (when (eq ABStringComponent.jcell_NULL_STRING_COMPONENT :jnone) (setq ABStringComponent.jcell_NULL_STRING_COMPONENT nil) (setq ABStringComponent.jcell_NULL_STRING_COMPONENT (ABStringComponent.jnew_2 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))))
  ABStringComponent.jcell_NULL_STRING_COMPONENT)
(defun ABStringComponent.jset_NULL_STRING_COMPONENT (value) (setq ABStringComponent.jcell_NULL_STRING_COMPONENT value))
(gv-define-simple-setter ABStringComponent.jstatic_NULL_STRING_COMPONENT ABStringComponent.jset_NULL_STRING_COMPONENT)

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (cl-defgeneric jm_getBackgroundBasicColor_0 (this)))
(cl-defmethod jm_getBackgroundBasicColor_0 ((this ABStringComponent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))))

    
(defun ABStringComponent.jnew_2 (l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'ABStringComponent)))
    (ABStringComponent.jinit_2 this l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun ABStringComponent.jinit_2 (this l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (cl-defgeneric jm_getForegroundBasicColor_0 (this)))
(cl-defmethod jm_getForegroundBasicColor_0 ((this ABStringComponent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))))

    
(unless (fboundp 'jm_setForegroundBasicColor_1) (cl-defgeneric jm_setForegroundBasicColor_1 (this p1)))
(cl-defmethod jm_setForegroundBasicColor_1 ((this ABStringComponent) l_foregroundBasicColor)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ABStringComponent" "org.allbinary.graphics.form.item")

