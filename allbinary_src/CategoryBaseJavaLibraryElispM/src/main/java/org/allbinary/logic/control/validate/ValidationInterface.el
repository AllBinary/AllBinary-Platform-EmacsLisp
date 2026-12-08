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

(defclass ValidationInterface (JObject)
  ())

(defun ValidationInterface.jnew_0 ()
  (let ((this (make-instance 'ValidationInterface)))
    (ValidationInterface.jinit_0 this)
    this))

(defun ValidationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this ValidationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isValid")))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this ValidationInterface) l_document)
  (JR.throw (JR.newException "AbstractMethodError" "toValidationInfoNode")))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this ValidationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toValidationInfoDoc")))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this ValidationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "validationInfo")))


(JR.classPackage "ValidationInterface" "org.allbinary.logic.control.validate")

