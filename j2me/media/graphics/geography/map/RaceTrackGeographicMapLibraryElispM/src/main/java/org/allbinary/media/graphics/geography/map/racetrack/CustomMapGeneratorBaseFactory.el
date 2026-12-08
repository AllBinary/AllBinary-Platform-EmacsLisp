;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass CustomMapGeneratorBaseFactory (JObject)
  ())

(defvar CustomMapGeneratorBaseFactory.jcell_instance :jnone)
(defun CustomMapGeneratorBaseFactory.jstatic_instance ()
  (when (eq CustomMapGeneratorBaseFactory.jcell_instance :jnone) (setq CustomMapGeneratorBaseFactory.jcell_instance nil) (setq CustomMapGeneratorBaseFactory.jcell_instance (CustomMapGeneratorBaseFactory.jnew_0)))
  CustomMapGeneratorBaseFactory.jcell_instance)
(defun CustomMapGeneratorBaseFactory.jset_instance (value) (setq CustomMapGeneratorBaseFactory.jcell_instance value))
(gv-define-simple-setter CustomMapGeneratorBaseFactory.jstatic_instance CustomMapGeneratorBaseFactory.jset_instance)

    
(defun CustomMapGeneratorBaseFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CustomMapGeneratorBaseFactory.jstatic_instance)))))

    
(defun CustomMapGeneratorBaseFactory.jnew_0 ()
  (let ((this (make-instance 'CustomMapGeneratorBaseFactory)))
    (CustomMapGeneratorBaseFactory.jinit_0 this)
    this))

(defun CustomMapGeneratorBaseFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_create_1) (cl-defgeneric jm_create_1 (this p1)))
(cl-defmethod jm_create_1 ((this CustomMapGeneratorBaseFactory) l_raceTrackGeographicMap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CustomMapGeneratorBase.jnew_0)))))


(JR.classPackage "CustomMapGeneratorBaseFactory" "org.allbinary.media.graphics.geography.map.racetrack")

