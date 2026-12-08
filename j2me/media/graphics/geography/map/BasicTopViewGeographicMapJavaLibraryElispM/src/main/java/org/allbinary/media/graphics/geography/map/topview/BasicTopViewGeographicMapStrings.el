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
;;;; package org.allbinary.media.graphics.geography.map.topview

(defclass BasicTopViewGeographicMapStrings (JObject)
  ((f_DEFAULT :initform nil)
   (f_OTHER :initform nil)
   (f_WALL :initform nil)
   (f_OFF_MAP :initform nil)
   (f_FLOOR :initform nil)
   (f_DOOR :initform nil)
   (f_STAIRS_UP :initform nil)
   (f_STAIRS_DOWN :initform nil)))

(defvar BasicTopViewGeographicMapStrings.jcell_instance :jnone)
(defun BasicTopViewGeographicMapStrings.jstatic_instance ()
  (when (eq BasicTopViewGeographicMapStrings.jcell_instance :jnone) (setq BasicTopViewGeographicMapStrings.jcell_instance nil) (setq BasicTopViewGeographicMapStrings.jcell_instance (BasicTopViewGeographicMapStrings.jnew_0)))
  BasicTopViewGeographicMapStrings.jcell_instance)
(defun BasicTopViewGeographicMapStrings.jset_instance (value) (setq BasicTopViewGeographicMapStrings.jcell_instance value))
(gv-define-simple-setter BasicTopViewGeographicMapStrings.jstatic_instance BasicTopViewGeographicMapStrings.jset_instance)

(defun BasicTopViewGeographicMapStrings.jnew_0 ()
  (let ((this (make-instance 'BasicTopViewGeographicMapStrings)))
    (BasicTopViewGeographicMapStrings.jinit_0 this)
    this))

(defun BasicTopViewGeographicMapStrings.jinit_0 (this)
    (setf (slot-value this 'f_DEFAULT) "Default")
    (setf (slot-value this 'f_OTHER) "Other")
    (setf (slot-value this 'f_WALL) "Wall")
    (setf (slot-value this 'f_OFF_MAP) "OffMap")
    (setf (slot-value this 'f_FLOOR) "Floor")
    (setf (slot-value this 'f_DOOR) "Door")
    (setf (slot-value this 'f_STAIRS_UP) "StairsUp")
    (setf (slot-value this 'f_STAIRS_DOWN) "StairsDown")
  this)

    
(defun BasicTopViewGeographicMapStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicTopViewGeographicMapStrings.jstatic_instance)))))


(JR.classPackage "BasicTopViewGeographicMapStrings" "org.allbinary.media.graphics.geography.map.topview")

