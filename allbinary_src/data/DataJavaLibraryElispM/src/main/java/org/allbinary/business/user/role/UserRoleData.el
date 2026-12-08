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
;;;; package org.allbinary.business.user.role

(defclass UserRoleData (JObject)
  ())

(defvar UserRoleData.jcell_NAME :jnone)
(defun UserRoleData.jstatic_NAME ()
  (when (eq UserRoleData.jcell_NAME :jnone) (setq UserRoleData.jcell_NAME nil) (setq UserRoleData.jcell_NAME "ROLE"))
  UserRoleData.jcell_NAME)
(defun UserRoleData.jset_NAME (value) (setq UserRoleData.jcell_NAME value))
(gv-define-simple-setter UserRoleData.jstatic_NAME UserRoleData.jset_NAME)

    
(defun UserRoleData.jnew_0 ()
  (let ((this (make-instance 'UserRoleData)))
    (UserRoleData.jinit_0 this)
    this))

(defun UserRoleData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "UserRoleData" "org.allbinary.business.user.role")

