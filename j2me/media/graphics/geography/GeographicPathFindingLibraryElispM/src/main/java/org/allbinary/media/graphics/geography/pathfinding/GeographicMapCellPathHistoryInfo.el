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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(defclass GeographicMapCellPathHistoryInfo (JObject)
  ((f_previousGeographicMapCellPosition :initform nil)
   (f_previousOnPathGeographicMapCellPosition :initform nil)
   (f_nextUnvisitedOnPathGeographicMapCellPosition :initform nil)
   (f_nextOnPathGeographicMapCellPosition :initform nil)
   (f_nextChosenOnPathGeographicMapCellPosition :initform nil)))

(defun GeographicMapCellPathHistoryInfo.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPathHistoryInfo)))
    (GeographicMapCellPathHistoryInfo.jinit_0 this)
    this))

(defun GeographicMapCellPathHistoryInfo.jinit_0 (this)
    (setf (slot-value this 'f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_previousOnPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_nextUnvisitedOnPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_nextOnPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_nextChosenOnPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
  this)

    
(unless (fboundp 'jm_getPreviousGeographicMapCellPosition_0) (cl-defgeneric jm_getPreviousGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getPreviousGeographicMapCellPosition_0 ((this GeographicMapCellPathHistoryInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_previousGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setPreviousGeographicMapCellPosition_1) (cl-defgeneric jm_setPreviousGeographicMapCellPosition_1 (this p1)))
(cl-defmethod jm_setPreviousGeographicMapCellPosition_1 ((this GeographicMapCellPathHistoryInfo) l_previousGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_previousGeographicMapCellPosition) l_previousGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getPreviousOnPathGeographicMapCellPosition_0) (cl-defgeneric jm_getPreviousOnPathGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getPreviousOnPathGeographicMapCellPosition_0 ((this GeographicMapCellPathHistoryInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_previousOnPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setPreviousOnPathGeographicMapCellPosition_1) (cl-defgeneric jm_setPreviousOnPathGeographicMapCellPosition_1 (this p1)))
(cl-defmethod jm_setPreviousOnPathGeographicMapCellPosition_1 ((this GeographicMapCellPathHistoryInfo) l_previousOnPathGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_previousOnPathGeographicMapCellPosition) l_previousOnPathGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getNextUnvisitedOnPathGeographicMapCellPosition_0) (cl-defgeneric jm_getNextUnvisitedOnPathGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getNextUnvisitedOnPathGeographicMapCellPosition_0 ((this GeographicMapCellPathHistoryInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_nextUnvisitedOnPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setNextUnvisitedOnPathGeographicMapCellPosition_1) (cl-defgeneric jm_setNextUnvisitedOnPathGeographicMapCellPosition_1 (this p1)))
(cl-defmethod jm_setNextUnvisitedOnPathGeographicMapCellPosition_1 ((this GeographicMapCellPathHistoryInfo) l_nextUnvisitedOnPathGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_nextUnvisitedOnPathGeographicMapCellPosition) l_nextUnvisitedOnPathGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getNextOnPathGeographicMapCellPosition_0) (cl-defgeneric jm_getNextOnPathGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getNextOnPathGeographicMapCellPosition_0 ((this GeographicMapCellPathHistoryInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_nextOnPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setNextOnPathGeographicMapCellPosition_1) (cl-defgeneric jm_setNextOnPathGeographicMapCellPosition_1 (this p1)))
(cl-defmethod jm_setNextOnPathGeographicMapCellPosition_1 ((this GeographicMapCellPathHistoryInfo) l_nextOnPathGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_nextOnPathGeographicMapCellPosition) l_nextOnPathGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getNextChosenOnPathGeographicMapCellPosition_0) (cl-defgeneric jm_getNextChosenOnPathGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getNextChosenOnPathGeographicMapCellPosition_0 ((this GeographicMapCellPathHistoryInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_nextChosenOnPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setNextChosenOnPathGeographicMapCellPosition_1) (cl-defgeneric jm_setNextChosenOnPathGeographicMapCellPosition_1 (this p1)))
(cl-defmethod jm_setNextChosenOnPathGeographicMapCellPosition_1 ((this GeographicMapCellPathHistoryInfo) l_nextChosenOnPathGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_nextChosenOnPathGeographicMapCellPosition) l_nextChosenOnPathGeographicMapCellPosition))))


(JR.classPackage "GeographicMapCellPathHistoryInfo" "org.allbinary.media.graphics.geography.pathfinding")

