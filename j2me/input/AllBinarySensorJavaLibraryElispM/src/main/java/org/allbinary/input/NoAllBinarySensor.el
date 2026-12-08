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

(defclass NoAllBinarySensor (AllBinarySensor)
  ())

(defvar NoAllBinarySensor.jcell_instance :jnone)
(defun NoAllBinarySensor.jstatic_instance ()
  (when (eq NoAllBinarySensor.jcell_instance :jnone) (setq NoAllBinarySensor.jcell_instance nil) (setq NoAllBinarySensor.jcell_instance (NoAllBinarySensor.jnew_0)))
  NoAllBinarySensor.jcell_instance)
(defun NoAllBinarySensor.jset_instance (value) (setq NoAllBinarySensor.jcell_instance value))
(gv-define-simple-setter NoAllBinarySensor.jstatic_instance NoAllBinarySensor.jset_instance)

    
(defun NoAllBinarySensor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoAllBinarySensor.jstatic_instance)))))

    
(defun NoAllBinarySensor.jnew_0 ()
  (let ((this (make-instance 'NoAllBinarySensor)))
    (NoAllBinarySensor.jinit_0 this)
    this))

(defun NoAllBinarySensor.jinit_0 (this)
  (JR.superInit "AllBinarySensor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)
(JR.inheritStatics "NoAllBinarySensor" "AllBinarySensor")


(JR.classPackage "NoAllBinarySensor" "org.allbinary.input")

