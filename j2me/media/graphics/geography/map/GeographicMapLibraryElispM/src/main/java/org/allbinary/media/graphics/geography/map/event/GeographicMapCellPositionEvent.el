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

(defclass GeographicMapCellPositionEvent (AllBinaryEventObject)
  ((f_geographicMapCellPosition :initform nil)))

    
(defun GeographicMapCellPositionEvent.jnew_2 (l_anyType l_geographicMapCellPosition)
  (let ((this (make-instance 'GeographicMapCellPositionEvent)))
    (GeographicMapCellPositionEvent.jinit_2 this l_anyType l_geographicMapCellPosition)
    this))

(defun GeographicMapCellPositionEvent.jinit_2 (this l_anyType l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
    (setf (slot-value this 'f_geographicMapCellPosition) (slot-value (CellPositionFactory.jm_getInstance_0) 'f_NONE)) nil)
        (setf (JR.lexicalField this 'f_geographicMapCellPosition) l_geographicMapCellPosition)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this GeographicMapCellPositionEvent) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_setSource_1 this l_anyType))))

    
(unless (fboundp 'jm_setGeographicMapCellPosition_1) (cl-defgeneric jm_setGeographicMapCellPosition_1 (this p1)))
(cl-defmethod jm_setGeographicMapCellPosition_1 ((this GeographicMapCellPositionEvent) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapCellPosition) l_geographicMapCellPosition))))

    
(unless (fboundp 'jm_getGeographicMapCellPosition_0) (cl-defgeneric jm_getGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getGeographicMapCellPosition_0 ((this GeographicMapCellPositionEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_geographicMapCellPosition)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GeographicMapCellPositionEvent))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "CellPositionEvent: ")
        (jm_append_1 l_stringBuffer (JR.unescape "\\nGeographicMapCellPosition: "))
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getGeographicMapCellPosition_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "GeographicMapCellPositionEvent" "AllBinaryEventObject")


(JR.classPackage "GeographicMapCellPositionEvent" "org.allbinary.media.graphics.geography.map.event")

