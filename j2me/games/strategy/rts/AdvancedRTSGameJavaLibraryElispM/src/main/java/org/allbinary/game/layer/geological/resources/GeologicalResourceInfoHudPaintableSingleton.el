;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.geological.resources

(defclass GeologicalResourceInfoHudPaintableSingleton (JObject)
  ())

(defvar GeologicalResourceInfoHudPaintableSingleton.jcell_instance :jnone)
(defun GeologicalResourceInfoHudPaintableSingleton.jstatic_instance ()
  (when (eq GeologicalResourceInfoHudPaintableSingleton.jcell_instance :jnone) (setq GeologicalResourceInfoHudPaintableSingleton.jcell_instance nil) (setq GeologicalResourceInfoHudPaintableSingleton.jcell_instance (GeologicalResourceInfoHudPaintable.jnew_0)))
  GeologicalResourceInfoHudPaintableSingleton.jcell_instance)
(defun GeologicalResourceInfoHudPaintableSingleton.jset_instance (value) (setq GeologicalResourceInfoHudPaintableSingleton.jcell_instance value))
(gv-define-simple-setter GeologicalResourceInfoHudPaintableSingleton.jstatic_instance GeologicalResourceInfoHudPaintableSingleton.jset_instance)

(defun GeologicalResourceInfoHudPaintableSingleton.jnew_0 ()
  (let ((this (make-instance 'GeologicalResourceInfoHudPaintableSingleton)))
    (GeologicalResourceInfoHudPaintableSingleton.jinit_0 this)
    this))

(defun GeologicalResourceInfoHudPaintableSingleton.jinit_0 (this)
  this)

    
(defun GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GeologicalResourceInfoHudPaintableSingleton.jstatic_instance)))))


(JR.classPackage "GeologicalResourceInfoHudPaintableSingleton" "org.allbinary.game.layer.geological.resources")

