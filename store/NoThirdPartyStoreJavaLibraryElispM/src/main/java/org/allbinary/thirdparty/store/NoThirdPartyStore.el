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
;;;; package org.allbinary.thirdparty.store

(defclass NoThirdPartyStore (ThirdPartyStore)
  ())

    
(defun NoThirdPartyStore.jnew_0 ()
  (let ((this (make-instance 'NoThirdPartyStore)))
    (NoThirdPartyStore.jinit_0 this)
    this))

(defun NoThirdPartyStore.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ThirdPartyStore" 1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) nil)))
  this)

    
(unless (fboundp 'jm_authorize_1) (cl-defgeneric jm_authorize_1 (this p1)))
(cl-defmethod jm_authorize_1 ((this NoThirdPartyStore) l_clientInformationInterface)
  (let ()
    (cl-block jreturn
        (jm_setAuthorized_1 this t))))
(JR.inheritStatics "NoThirdPartyStore" "ThirdPartyStore")


(JR.classPackage "NoThirdPartyStore" "org.allbinary.thirdparty.store")

