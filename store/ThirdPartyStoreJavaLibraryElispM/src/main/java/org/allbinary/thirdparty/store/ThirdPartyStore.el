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

(defclass ThirdPartyStore (JObject)
  ((f_authorized :initform nil)
   (f_name :initform nil)))

    
(defun ThirdPartyStore.jnew_1 (l_name)
  (let ((this (make-instance 'ThirdPartyStore)))
    (ThirdPartyStore.jinit_1 this l_name)
    this))

(defun ThirdPartyStore.jinit_1 (this l_name)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)))
  this)

    
(unless (fboundp 'jm_authorize_1) (cl-defgeneric jm_authorize_1 (this p1)))
(cl-defmethod jm_authorize_1 ((this ThirdPartyStore) l_clientInformationInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isAuthorized_0) (cl-defgeneric jm_isAuthorized_0 (this)))
(cl-defmethod jm_isAuthorized_0 ((this ThirdPartyStore))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_authorized)))))

    
(unless (fboundp 'jm_setAuthorized_1) (cl-defgeneric jm_setAuthorized_1 (this p1)))
(cl-defmethod jm_setAuthorized_1 ((this ThirdPartyStore) l_authorized)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_authorized) l_authorized))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this ThirdPartyStore))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "ThirdPartyStore" "org.allbinary.thirdparty.store")

