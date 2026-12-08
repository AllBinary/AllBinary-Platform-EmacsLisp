;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(defclass FakeLayerManager (AllBinaryGameLayerManager)
  ((f_geographicMapInterfaceArray :initform nil)
   (f_cachedGeographicMapCellTypes :initform nil)))

(JR.registerInterfaces (quote FakeLayerManager) (quote (GeographicMapCompositeInterface )))

    
(defun FakeLayerManager.jnew_1 (l_gameInfo)
  (let ((this (make-instance 'FakeLayerManager)))
    (FakeLayerManager.jinit_1 this l_gameInfo)
    this))

(defun FakeLayerManager.jinit_1 (this l_gameInfo)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryGameLayerManager" 3 this (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE) l_gameInfo)
    (setf (slot-value this 'f_geographicMapInterfaceArray) (BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY))
    (setf (slot-value this 'f_cachedGeographicMapCellTypes) (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)) nil)))
  this)

    
(unless (fboundp 'jm_getGeographicMapInterface_0) (cl-defgeneric jm_getGeographicMapInterface_0 (this)))
(cl-defmethod jm_getGeographicMapInterface_0 ((this FakeLayerManager))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_geographicMapInterfaceArray)))))

    
(unless (fboundp 'jm_setGeographicMapInterface_1) (cl-defgeneric jm_setGeographicMapInterface_1 (this p1)))
(cl-defmethod jm_setGeographicMapInterface_1 ((this FakeLayerManager) l_geographicMapInterfaceArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapInterfaceArray) l_geographicMapInterfaceArray)
        (setf (JR.lexicalField this 'f_cachedGeographicMapCellTypes) (JR.newArray nil (length (JR.lexicalField this 'f_geographicMapInterfaceArray)))))))

    
(unless (fboundp 'jm_geographicMapCellTypeArray_0) (cl-defgeneric jm_geographicMapCellTypeArray_0 (this)))
(cl-defmethod jm_geographicMapCellTypeArray_0 ((this FakeLayerManager))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cachedGeographicMapCellTypes)))))
(JR.inheritStatics "FakeLayerManager" "AllBinaryGameLayerManager")
(JR.inheritStatics "FakeLayerManager" "GeographicMapCompositeInterface")


(JR.classPackage "FakeLayerManager" "org.allbinary.game.layer")

