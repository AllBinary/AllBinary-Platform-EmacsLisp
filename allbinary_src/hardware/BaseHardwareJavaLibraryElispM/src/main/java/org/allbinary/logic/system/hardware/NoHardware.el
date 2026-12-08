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
;;;; package org.allbinary.logic.system.hardware

(defclass NoHardware (JObject)
  ())

(JR.registerInterfaces (quote NoHardware) (quote (HardwareInterface )))

(defvar NoHardware.jcell_instance :jnone)
(defun NoHardware.jstatic_instance ()
  (when (eq NoHardware.jcell_instance :jnone) (setq NoHardware.jcell_instance nil) (setq NoHardware.jcell_instance (NoHardware.jnew_0)))
  NoHardware.jcell_instance)
(defun NoHardware.jset_instance (value) (setq NoHardware.jcell_instance value))
(gv-define-simple-setter NoHardware.jstatic_instance NoHardware.jset_instance)

(defun NoHardware.jnew_0 ()
  (let ((this (make-instance 'NoHardware)))
    (NoHardware.jinit_0 this)
    this))

(defun NoHardware.jinit_0 (this)
  this)

    
(defun NoHardware.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoHardware.jstatic_instance)))))

    
(unless (fboundp 'jm_getComponent_1) (cl-defgeneric jm_getComponent_1 (this p1)))
(cl-defmethod jm_getComponent_1 ((this NoHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoHardwareComponent.jm_getInstance_0)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this NoHardware))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "No Hardware"))))

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this NoHardware) l_hardwareInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_difference_1) (cl-defgeneric jm_difference_1 (this p1)))
(cl-defmethod jm_difference_1 ((this NoHardware) l_hardwareInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE)))))
(JR.inheritStatics "NoHardware" "HardwareInterface")


(JR.classPackage "NoHardware" "org.allbinary.logic.system.hardware")

