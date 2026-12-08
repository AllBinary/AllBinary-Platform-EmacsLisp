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
;;;; package org.allbinary.logic.control.validate

(defclass ValidatorBase (JObject)
  ())

(JR.registerInterfaces (quote ValidatorBase) (quote (ValidatorBaseInterface )))

(defvar ValidatorBase.jcell_instance :jnone)
(defun ValidatorBase.jstatic_instance ()
  (when (eq ValidatorBase.jcell_instance :jnone) (setq ValidatorBase.jcell_instance nil) (setq ValidatorBase.jcell_instance (ValidatorBase.jnew_0)))
  ValidatorBase.jcell_instance)
(defun ValidatorBase.jset_instance (value) (setq ValidatorBase.jcell_instance value))
(gv-define-simple-setter ValidatorBase.jstatic_instance ValidatorBase.jset_instance)

    
(defun ValidatorBase.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ValidatorBase.jstatic_instance)))))

    
(defun ValidatorBase.jnew_0 ()
  (let ((this (make-instance 'ValidatorBase)))
    (ValidatorBase.jinit_0 this)
    this))

(defun ValidatorBase.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this ValidatorBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE)))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this ValidatorBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_toHashtable_0) (cl-defgeneric jm_toHashtable_0 (this)))
(cl-defmethod jm_toHashtable_0 ((this ValidatorBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE)))))

    
(unless (fboundp 'jm_toList_0) (cl-defgeneric jm_toList_0 (this)))
(cl-defmethod jm_toList_0 ((this ValidatorBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))))))
(JR.inheritStatics "ValidatorBase" "ValidatorBaseInterface")


(JR.classPackage "ValidatorBase" "org.allbinary.logic.control.validate")

