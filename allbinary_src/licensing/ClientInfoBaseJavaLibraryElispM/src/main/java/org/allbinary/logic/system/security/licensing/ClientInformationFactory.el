;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.logic.system.security.licensing

(defclass ClientInformationFactory (JObject)
  ())

(defun ClientInformationFactory.jnew_0 ()
  (let ((this (make-instance 'ClientInformationFactory)))
    (ClientInformationFactory.jinit_0 this)
    this))

(defun ClientInformationFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this ClientInformationFactory))
  (let (l_logUtil l_commonStrings l_stringUtil)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_NOT_IMPLEMENTED) this (slot-value l_commonStrings 'f_GET_INSTANCE))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (cl-return-from jreturn (ClientInformation.jnew_4 (slot-value l_stringUtil 'f_NULL_STRING) (slot-value l_stringUtil 'f_NULL_STRING) (slot-value l_stringUtil 'f_NULL_STRING) (slot-value l_stringUtil 'f_NULL_STRING))))))


(JR.classPackage "ClientInformationFactory" "org.allbinary.logic.system.security.licensing")

