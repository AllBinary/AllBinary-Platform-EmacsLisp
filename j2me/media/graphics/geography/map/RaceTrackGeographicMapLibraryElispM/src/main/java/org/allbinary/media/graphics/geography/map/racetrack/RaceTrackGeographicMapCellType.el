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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass RaceTrackGeographicMapCellType (GeographicMapCellType)
  ((f_name :initform nil)
   (f_travelCost :initform 0)))

    
(defun RaceTrackGeographicMapCellType.jnew_4 (l_name l_type l_travelCost l_reset)
  (let ((this (make-instance 'RaceTrackGeographicMapCellType)))
    (RaceTrackGeographicMapCellType.jinit_4 this l_name l_type l_travelCost l_reset)
    this))

(defun RaceTrackGeographicMapCellType.jinit_4 (this l_name l_type l_travelCost l_reset)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GeographicMapCellType" 2 this l_type l_reset)
    
     nil)
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_travelCost) l_travelCost)))
  this)

    
(unless (fboundp 'jm_getTravelCost_0) (cl-defgeneric jm_getTravelCost_0 (this)))
(cl-defmethod jm_getTravelCost_0 ((this RaceTrackGeographicMapCellType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_travelCost)))))
(JR.inheritStatics "RaceTrackGeographicMapCellType" "GeographicMapCellType")


(JR.classPackage "RaceTrackGeographicMapCellType" "org.allbinary.media.graphics.geography.map.racetrack")

