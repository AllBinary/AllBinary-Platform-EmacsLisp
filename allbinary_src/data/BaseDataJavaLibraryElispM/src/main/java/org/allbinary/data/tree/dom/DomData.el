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
;;;; package org.allbinary.data.tree.dom

(defclass DomData (JObject)
  ())

(defvar DomData.jcell_ID :jnone)
(defun DomData.jstatic_ID ()
  (when (eq DomData.jcell_ID :jnone) (setq DomData.jcell_ID nil) (setq DomData.jcell_ID "id"))
  DomData.jcell_ID)
(defun DomData.jset_ID (value) (setq DomData.jcell_ID value))
(gv-define-simple-setter DomData.jstatic_ID DomData.jset_ID)

(defvar DomData.jcell_CHILD :jnone)
(defun DomData.jstatic_CHILD ()
  (when (eq DomData.jcell_CHILD :jnone) (setq DomData.jcell_CHILD nil) (setq DomData.jcell_CHILD "child"))
  DomData.jcell_CHILD)
(defun DomData.jset_CHILD (value) (setq DomData.jcell_CHILD value))
(gv-define-simple-setter DomData.jstatic_CHILD DomData.jset_CHILD)

(defvar DomData.jcell_NAME :jnone)
(defun DomData.jstatic_NAME ()
  (when (eq DomData.jcell_NAME :jnone) (setq DomData.jcell_NAME nil) (setq DomData.jcell_NAME "name"))
  DomData.jcell_NAME)
(defun DomData.jset_NAME (value) (setq DomData.jcell_NAME value))
(gv-define-simple-setter DomData.jstatic_NAME DomData.jset_NAME)

(defvar DomData.jcell_VALUE :jnone)
(defun DomData.jstatic_VALUE ()
  (when (eq DomData.jcell_VALUE :jnone) (setq DomData.jcell_VALUE nil) (setq DomData.jcell_VALUE "value"))
  DomData.jcell_VALUE)
(defun DomData.jset_VALUE (value) (setq DomData.jcell_VALUE value))
(gv-define-simple-setter DomData.jstatic_VALUE DomData.jset_VALUE)

(defvar DomData.jcell_INDEX :jnone)
(defun DomData.jstatic_INDEX ()
  (when (eq DomData.jcell_INDEX :jnone) (setq DomData.jcell_INDEX nil) (setq DomData.jcell_INDEX "index"))
  DomData.jcell_INDEX)
(defun DomData.jset_INDEX (value) (setq DomData.jcell_INDEX value))
(gv-define-simple-setter DomData.jstatic_INDEX DomData.jset_INDEX)

    
(defun DomData.jnew_0 ()
  (let ((this (make-instance 'DomData)))
    (DomData.jinit_0 this)
    this))

(defun DomData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "DomData" "org.allbinary.data.tree.dom")

