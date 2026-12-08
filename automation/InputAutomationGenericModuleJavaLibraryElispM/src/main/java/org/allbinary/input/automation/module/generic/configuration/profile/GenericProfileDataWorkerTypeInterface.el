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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile

(defclass GenericProfileDataWorkerTypeInterface (JObject)
  ())

(defun GenericProfileDataWorkerTypeInterface.jnew_0 ()
  (let ((this (make-instance 'GenericProfileDataWorkerTypeInterface)))
    (GenericProfileDataWorkerTypeInterface.jinit_0 this)
    this))

(defun GenericProfileDataWorkerTypeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GenericProfileDataWorkerTypeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this GenericProfileDataWorkerTypeInterface) l_name)
  (JR.throw (JR.newException "AbstractMethodError" "setName")))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GenericProfileDataWorkerTypeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toString")))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this GenericProfileDataWorkerTypeInterface) l_document)
  (JR.throw (JR.newException "AbstractMethodError" "toXmlNode")))


(JR.classPackage "GenericProfileDataWorkerTypeInterface" "org.allbinary.input.automation.module.generic.configuration.profile")

