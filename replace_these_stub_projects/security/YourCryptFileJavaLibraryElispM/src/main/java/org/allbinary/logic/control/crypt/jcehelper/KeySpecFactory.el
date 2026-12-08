;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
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
;;;; package org.allbinary.logic.control.crypt.jcehelper

(defclass KeySpecFactory (JObject)
  ())

(defvar KeySpecFactory.jcell_DES :jnone)
(defun KeySpecFactory.jstatic_DES ()
  (when (eq KeySpecFactory.jcell_DES :jnone) (setq KeySpecFactory.jcell_DES nil) (setq KeySpecFactory.jcell_DES "DES"))
  KeySpecFactory.jcell_DES)
(defun KeySpecFactory.jset_DES (value) (setq KeySpecFactory.jcell_DES value))
(gv-define-simple-setter KeySpecFactory.jstatic_DES KeySpecFactory.jset_DES)

(defvar KeySpecFactory.jcell_DESEDE :jnone)
(defun KeySpecFactory.jstatic_DESEDE ()
  (when (eq KeySpecFactory.jcell_DESEDE :jnone) (setq KeySpecFactory.jcell_DESEDE nil) (setq KeySpecFactory.jcell_DESEDE "DESede"))
  KeySpecFactory.jcell_DESEDE)
(defun KeySpecFactory.jset_DESEDE (value) (setq KeySpecFactory.jcell_DESEDE value))
(gv-define-simple-setter KeySpecFactory.jstatic_DESEDE KeySpecFactory.jset_DESEDE)

    
(defun KeySpecFactory.jnew_0 ()
  (let ((this (make-instance 'KeySpecFactory)))
    (KeySpecFactory.jinit_0 this)
    this))

(defun KeySpecFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun KeySpecFactory.jm_getInstance_2 (l_algorithm l_keyData)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "KeySpecFactory" "org.allbinary.logic.control.crypt.jcehelper")

