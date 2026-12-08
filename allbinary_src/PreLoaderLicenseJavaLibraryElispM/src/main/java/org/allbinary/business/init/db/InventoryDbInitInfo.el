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
;;;; package org.allbinary.business.init.db

(defclass InventoryDbInitInfo (DbInitInfo)
  ())

(defvar InventoryDbInitInfo.jcell_INITFILE :jnone)
(defun InventoryDbInitInfo.jstatic_INITFILE ()
  (when (eq InventoryDbInitInfo.jcell_INITFILE :jnone) (setq InventoryDbInitInfo.jcell_INITFILE nil) (setq InventoryDbInitInfo.jcell_INITFILE "inventorydbinitdata.dat"))
  InventoryDbInitInfo.jcell_INITFILE)
(defun InventoryDbInitInfo.jset_INITFILE (value) (setq InventoryDbInitInfo.jcell_INITFILE value))
(gv-define-simple-setter InventoryDbInitInfo.jstatic_INITFILE InventoryDbInitInfo.jset_INITFILE)

    
(defun InventoryDbInitInfo.jnew_0 ()
  (let ((this (make-instance 'InventoryDbInitInfo)))
    (InventoryDbInitInfo.jinit_0 this)
    this))

(defun InventoryDbInitInfo.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this (InventoryDbInitInfo.jstatic_INITFILE) t) nil)))
  this)

    
(defun InventoryDbInitInfo.jnew_1 (l_read)
  (let ((this (make-instance 'InventoryDbInitInfo)))
    (InventoryDbInitInfo.jinit_1 this l_read)
    this))

(defun InventoryDbInitInfo.jinit_1 (this l_read)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbInitInfo" 2 this (InventoryDbInitInfo.jstatic_INITFILE) l_read) nil)))
  this)
(JR.inheritStatics "InventoryDbInitInfo" "DbInitInfo")


(JR.classPackage "InventoryDbInitInfo" "org.allbinary.business.init.db")

