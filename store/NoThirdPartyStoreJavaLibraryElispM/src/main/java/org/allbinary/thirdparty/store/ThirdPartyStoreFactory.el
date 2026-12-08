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

(defclass ThirdPartyStoreFactory (JObject)
  ())

(defvar ThirdPartyStoreFactory.jcell_instance :jnone)
(defun ThirdPartyStoreFactory.jstatic_instance ()
  (when (eq ThirdPartyStoreFactory.jcell_instance :jnone) (setq ThirdPartyStoreFactory.jcell_instance nil) (setq ThirdPartyStoreFactory.jcell_instance (NoThirdPartyStore.jnew_0)))
  ThirdPartyStoreFactory.jcell_instance)
(defun ThirdPartyStoreFactory.jset_instance (value) (setq ThirdPartyStoreFactory.jcell_instance value))
(gv-define-simple-setter ThirdPartyStoreFactory.jstatic_instance ThirdPartyStoreFactory.jset_instance)

    
(defun ThirdPartyStoreFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ThirdPartyStoreFactory.jstatic_instance)))))

    
(defun ThirdPartyStoreFactory.jnew_0 ()
  (let ((this (make-instance 'ThirdPartyStoreFactory)))
    (ThirdPartyStoreFactory.jinit_0 this)
    this))

(defun ThirdPartyStoreFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ThirdPartyStoreFactory" "org.allbinary.thirdparty.store")

