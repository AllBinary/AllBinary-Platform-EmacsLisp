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
;;;; package org.allbinary.business.user.modules.admin.store.web.wizard

(defclass WizardWebStoreAdminUserFactory (JObject)
  ())

(JR.registerInterfaces (quote WizardWebStoreAdminUserFactory) (quote (UserFactoryInterface )))

    
(defun WizardWebStoreAdminUserFactory.jnew_0 ()
  (let ((this (make-instance 'WizardWebStoreAdminUserFactory)))
    (WizardWebStoreAdminUserFactory.jinit_0 this)
    this))

(defun WizardWebStoreAdminUserFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this WizardWebStoreAdminUserFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WizardWebStoreAdminUser.jnew_0)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this WizardWebStoreAdminUserFactory) l_hashMap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WizardWebStoreAdminUser.jnew_1 l_hashMap)))))
(JR.inheritStatics "WizardWebStoreAdminUserFactory" "UserFactoryInterface")


(JR.classPackage "WizardWebStoreAdminUserFactory" "org.allbinary.business.user.modules.admin.store.web.wizard")

