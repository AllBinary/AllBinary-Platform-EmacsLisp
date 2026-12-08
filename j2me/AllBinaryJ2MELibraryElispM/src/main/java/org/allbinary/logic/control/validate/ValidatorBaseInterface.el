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

(defclass ValidatorBaseInterface (JObject)
  ())

(defun ValidatorBaseInterface.jnew_0 ()
  (let ((this (make-instance 'ValidatorBaseInterface)))
    (ValidatorBaseInterface.jinit_0 this)
    this))

(defun ValidatorBaseInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this ValidatorBaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isValid")))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this ValidatorBaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "validationInfo")))

    
(unless (fboundp 'jm_toHashtable_0) (cl-defgeneric jm_toHashtable_0 (this)))
(cl-defmethod jm_toHashtable_0 ((this ValidatorBaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toHashtable")))

    
(unless (fboundp 'jm_toList_0) (cl-defgeneric jm_toList_0 (this)))
(cl-defmethod jm_toList_0 ((this ValidatorBaseInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toList")))


(JR.classPackage "ValidatorBaseInterface" "org.allbinary.logic.control.validate")

