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
;;;; package org.allbinary.business.user.group

(defclass GroupData (JObject)
  ())

(defvar GroupData.jcell_NAME :jnone)
(defun GroupData.jstatic_NAME ()
  (when (eq GroupData.jcell_NAME :jnone) (setq GroupData.jcell_NAME nil) (setq GroupData.jcell_NAME "GROUP_NAME"))
  GroupData.jcell_NAME)
(defun GroupData.jset_NAME (value) (setq GroupData.jcell_NAME value))
(gv-define-simple-setter GroupData.jstatic_NAME GroupData.jset_NAME)

    
(defun GroupData.jnew_0 ()
  (let ((this (make-instance 'GroupData)))
    (GroupData.jinit_0 this)
    this))

(defun GroupData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GroupData" "org.allbinary.business.user.group")

