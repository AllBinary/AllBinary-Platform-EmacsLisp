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
;;;; package org.allbinary.game.layer.waypoint

(defclass WaypointInfoHudPaintableSingleton (JObject)
  ())

(defvar WaypointInfoHudPaintableSingleton.jcell_instance :jnone)
(defun WaypointInfoHudPaintableSingleton.jstatic_instance ()
  (when (eq WaypointInfoHudPaintableSingleton.jcell_instance :jnone) (setq WaypointInfoHudPaintableSingleton.jcell_instance nil) (setq WaypointInfoHudPaintableSingleton.jcell_instance (WaypointInfoHudPaintable.jnew_0)))
  WaypointInfoHudPaintableSingleton.jcell_instance)
(defun WaypointInfoHudPaintableSingleton.jset_instance (value) (setq WaypointInfoHudPaintableSingleton.jcell_instance value))
(gv-define-simple-setter WaypointInfoHudPaintableSingleton.jstatic_instance WaypointInfoHudPaintableSingleton.jset_instance)

(defun WaypointInfoHudPaintableSingleton.jnew_0 ()
  (let ((this (make-instance 'WaypointInfoHudPaintableSingleton)))
    (WaypointInfoHudPaintableSingleton.jinit_0 this)
    this))

(defun WaypointInfoHudPaintableSingleton.jinit_0 (this)
  this)

    
(defun WaypointInfoHudPaintableSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WaypointInfoHudPaintableSingleton.jstatic_instance)))))


(JR.classPackage "WaypointInfoHudPaintableSingleton" "org.allbinary.game.layer.waypoint")

