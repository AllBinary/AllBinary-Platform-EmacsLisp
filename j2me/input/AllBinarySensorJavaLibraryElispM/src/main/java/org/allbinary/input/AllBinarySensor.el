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
;;;; package org.allbinary.input

(defclass AllBinarySensor (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(JR.registerInterfaces (quote AllBinarySensor) (quote (AllBinarySensorListener )))

(defvar AllBinarySensor.jcell_NULL_ALLBINARY_SENSOR :jnone)
(defun AllBinarySensor.jstatic_NULL_ALLBINARY_SENSOR ()
  (when (eq AllBinarySensor.jcell_NULL_ALLBINARY_SENSOR :jnone) (setq AllBinarySensor.jcell_NULL_ALLBINARY_SENSOR nil) (setq AllBinarySensor.jcell_NULL_ALLBINARY_SENSOR (AllBinarySensor.jnew_0)))
  AllBinarySensor.jcell_NULL_ALLBINARY_SENSOR)
(defun AllBinarySensor.jset_NULL_ALLBINARY_SENSOR (value) (setq AllBinarySensor.jcell_NULL_ALLBINARY_SENSOR value))
(gv-define-simple-setter AllBinarySensor.jstatic_NULL_ALLBINARY_SENSOR AllBinarySensor.jset_NULL_ALLBINARY_SENSOR)

(defvar AllBinarySensor.jcell_max :jnone)
(defun AllBinarySensor.jstatic_max ()
  (when (eq AllBinarySensor.jcell_max :jnone) (setq AllBinarySensor.jcell_max 0) (setq AllBinarySensor.jcell_max 100))
  AllBinarySensor.jcell_max)
(defun AllBinarySensor.jset_max (value) (setq AllBinarySensor.jcell_max value))
(gv-define-simple-setter AllBinarySensor.jstatic_max AllBinarySensor.jset_max)

    
(defun AllBinarySensor.jnew_0 ()
  (let ((this (make-instance 'AllBinarySensor)))
    (AllBinarySensor.jinit_0 this)
    this))

(defun AllBinarySensor.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this AllBinarySensor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this AllBinarySensor))
  (let ()
    (cl-block jreturn nil)))

    
(defun AllBinarySensor.jm_setMax_1 (l_max)
  (let ()
    (cl-block jreturn
        (setf (AllBinarySensor.jstatic_max) l_max))))

    
(defun AllBinarySensor.jm_getMax_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinarySensor.jstatic_max)))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this AllBinarySensor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinarySensor.jm_getMax_0)))))

    
(unless (fboundp 'jm_shutdown_0) (cl-defgeneric jm_shutdown_0 (this)))
(cl-defmethod jm_shutdown_0 ((this AllBinarySensor))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "shutdown"))))

    
(unless (fboundp 'jm_onSensorChange_0) (cl-defgeneric jm_onSensorChange_0 (this)))
(cl-defmethod jm_onSensorChange_0 ((this AllBinarySensor))
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this))))
(JR.inheritStatics "AllBinarySensor" "AllBinarySensorListener")


(JR.classPackage "AllBinarySensor" "org.allbinary.input")

