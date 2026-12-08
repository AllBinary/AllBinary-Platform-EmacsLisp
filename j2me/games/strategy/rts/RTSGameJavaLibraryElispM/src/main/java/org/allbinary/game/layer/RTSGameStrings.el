;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass RTSGameStrings (JObject)
  ((f_DRAG_TO_SPOT :initform nil)
   (f_NOT_YOURS :initform nil)
   (f_NEW_UNIT :initform nil)
   (f_NEW_WAYPOINT :initform nil)
   (f_BUILDING :initform nil)
   (f_UPGRADE :initform nil)
   (f_DOWNGRADE :initform nil)
   (f_NO_MONEY :initform nil)
   (f_SPOT_TAKEN :initform nil)
   (f_BUILDING_COLLISION :initform nil)
   (f_STRUCTURE_TO_CLOSE :initform nil)
   (f_MAP_EDGE :initform nil)
   (f_ROAD_COLLISION :initform nil)
   (f_SELECT_BUILD_SPOT :initform nil)
   (f_BUILD_ON_PATH :initform nil)
   (f_DRAGGABLE :initform nil)))

(defvar RTSGameStrings.jcell_instance :jnone)
(defun RTSGameStrings.jstatic_instance ()
  (when (eq RTSGameStrings.jcell_instance :jnone) (setq RTSGameStrings.jcell_instance nil) (setq RTSGameStrings.jcell_instance (RTSGameStrings.jnew_0)))
  RTSGameStrings.jcell_instance)
(defun RTSGameStrings.jset_instance (value) (setq RTSGameStrings.jcell_instance value))
(gv-define-simple-setter RTSGameStrings.jstatic_instance RTSGameStrings.jset_instance)

(defun RTSGameStrings.jnew_0 ()
  (let ((this (make-instance 'RTSGameStrings)))
    (RTSGameStrings.jinit_0 this)
    this))

(defun RTSGameStrings.jinit_0 (this)
    (setf (slot-value this 'f_DRAG_TO_SPOT) "Please Drag")
    (setf (slot-value this 'f_NOT_YOURS) "Not Yours")
    (setf (slot-value this 'f_NEW_UNIT) "New Unit")
    (setf (slot-value this 'f_NEW_WAYPOINT) "New Waypoint")
    (setf (slot-value this 'f_BUILDING) "Building")
    (setf (slot-value this 'f_UPGRADE) "Upgrading")
    (setf (slot-value this 'f_DOWNGRADE) "Downgrading")
    (setf (slot-value this 'f_NO_MONEY) "Not Enough Money")
    (setf (slot-value this 'f_SPOT_TAKEN) "Spot Taken")
    (setf (slot-value this 'f_BUILDING_COLLISION) "Building Collision")
    (setf (slot-value this 'f_STRUCTURE_TO_CLOSE) "Building To Close")
    (setf (slot-value this 'f_MAP_EDGE) "Map Edge")
    (setf (slot-value this 'f_ROAD_COLLISION) "Road Collision")
    (setf (slot-value this 'f_SELECT_BUILD_SPOT) "Select Build Spot")
    (setf (slot-value this 'f_BUILD_ON_PATH) "Not On Path")
    (setf (slot-value this 'f_DRAGGABLE) "Draggable")
  this)

    
(defun RTSGameStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RTSGameStrings.jstatic_instance)))))


(JR.classPackage "RTSGameStrings" "org.allbinary.game.layer")

