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
;;;; package org.allbinary.media.graphics.geography.map.event

(defclass GeographicMapCellPositionEventUtil (JObject)
  ((f_geographicMapCellPositionEvent :initform nil)
   (f_geographicMapCellPositionEventHandler :initform nil)))

    
(defun GeographicMapCellPositionEventUtil.jnew_1 (l_anyType)
  (let ((this (make-instance 'GeographicMapCellPositionEventUtil)))
    (GeographicMapCellPositionEventUtil.jinit_1 this l_anyType)
    this))

(defun GeographicMapCellPositionEventUtil.jinit_1 (this l_anyType)
    
    (setf (slot-value this 'f_geographicMapCellPositionEventHandler) (GeographicMapCellPositionEventHandler.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapCellPositionEvent) (GeographicMapCellPositionEvent.jnew_2 l_anyType (slot-value (CellPositionFactory.jm_getInstance_0) 'f_NONE)))))
  this)

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this GeographicMapCellPositionEventUtil) l_geographicMapCellPositionTracking)
  (let ()
    (cl-block jreturn
        (jm_setGeographicMapCellPosition_1 (JR.lexicalField this 'f_geographicMapCellPositionEvent) (jm_getCurrentGeographicMapCellPosition_0 l_geographicMapCellPositionTracking))
        (jm_fireEvent_1 (JR.lexicalField this 'f_geographicMapCellPositionEventHandler) (JR.lexicalField this 'f_geographicMapCellPositionEvent)))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this GeographicMapCellPositionEventUtil) l_geographicMapCellPositionTracking)
  (let ()
    (cl-block jreturn
        (jm_setGeographicMapCellPosition_1 (JR.lexicalField this 'f_geographicMapCellPositionEvent) (jm_getCurrentGeographicMapCellPosition_0 l_geographicMapCellPositionTracking))
        (jm_fireRemoveEvent_1 (JR.lexicalField this 'f_geographicMapCellPositionEventHandler) (JR.lexicalField this 'f_geographicMapCellPositionEvent)))))


(JR.classPackage "GeographicMapCellPositionEventUtil" "org.allbinary.media.graphics.geography.map.event")

