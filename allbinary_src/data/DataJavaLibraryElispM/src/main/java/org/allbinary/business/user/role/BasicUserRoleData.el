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

(defclass BasicUserRoleData (JObject)
  ())

(defvar BasicUserRoleData.jcell_NAME :jnone)
(defun BasicUserRoleData.jstatic_NAME ()
  (when (eq BasicUserRoleData.jcell_NAME :jnone) (setq BasicUserRoleData.jcell_NAME nil) (setq BasicUserRoleData.jcell_NAME "BASIC_USER_ROLE_NAME"))
  BasicUserRoleData.jcell_NAME)
(defun BasicUserRoleData.jset_NAME (value) (setq BasicUserRoleData.jcell_NAME value))
(gv-define-simple-setter BasicUserRoleData.jstatic_NAME BasicUserRoleData.jset_NAME)

    
(defun BasicUserRoleData.jnew_0 ()
  (let ((this (make-instance 'BasicUserRoleData)))
    (BasicUserRoleData.jinit_0 this)
    this))

(defun BasicUserRoleData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "BasicUserRoleData" "org.allbinary.business.user.role")

