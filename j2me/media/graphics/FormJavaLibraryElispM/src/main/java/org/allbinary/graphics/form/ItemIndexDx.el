;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.graphics.form

(defclass ItemIndexDx (JObject)
  ())

(defvar ItemIndexDx.jcell_instance :jnone)
(defun ItemIndexDx.jstatic_instance ()
  (when (eq ItemIndexDx.jcell_instance :jnone) (setq ItemIndexDx.jcell_instance nil) (setq ItemIndexDx.jcell_instance (ItemIndexDx.jnew_0)))
  ItemIndexDx.jcell_instance)
(defun ItemIndexDx.jset_instance (value) (setq ItemIndexDx.jcell_instance value))
(gv-define-simple-setter ItemIndexDx.jstatic_instance ItemIndexDx.jset_instance)

(defun ItemIndexDx.jnew_0 ()
  (let ((this (make-instance 'ItemIndexDx)))
    (ItemIndexDx.jinit_0 this)
    this))

(defun ItemIndexDx.jinit_0 (this)
  this)

    
(defun ItemIndexDx.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ItemIndexDx.jstatic_instance)))))

    
(unless (fboundp 'jm_getDx_4) (cl-defgeneric jm_getDx_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getDx_4 ((this ItemIndexDx) l_index l_item l_dx l_dy)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))


(JR.classPackage "ItemIndexDx" "org.allbinary.graphics.form")

