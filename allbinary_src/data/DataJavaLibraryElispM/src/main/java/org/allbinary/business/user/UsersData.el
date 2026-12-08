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
;;;; package org.allbinary.business.user

(defclass UsersData (JObject)
  ())

(defvar UsersData.jcell_NAME :jnone)
(defun UsersData.jstatic_NAME ()
  (when (eq UsersData.jcell_NAME :jnone) (setq UsersData.jcell_NAME nil) (setq UsersData.jcell_NAME "USERS_NAME"))
  UsersData.jcell_NAME)
(defun UsersData.jset_NAME (value) (setq UsersData.jcell_NAME value))
(gv-define-simple-setter UsersData.jstatic_NAME UsersData.jset_NAME)

    
(defun UsersData.jnew_0 ()
  (let ((this (make-instance 'UsersData)))
    (UsersData.jinit_0 this)
    this))

(defun UsersData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "UsersData" "org.allbinary.business.user")

