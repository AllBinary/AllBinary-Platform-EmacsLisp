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
;;;; package org.allbinary.media.graphics.geography.map

(defclass GeographicMapInterface (JObject)
  ())

(defun GeographicMapInterface.jnew_0 ()
  (let ((this (make-instance 'GeographicMapInterface)))
    (GeographicMapInterface.jinit_0 this)
    this))

(defun GeographicMapInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this GeographicMapInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getId")))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GeographicMapInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this GeographicMapInterface))
  (JR.throw (JR.newException "AbstractMethodError" "reset")))

    
(unless (fboundp 'jm_getAllBinaryTiledLayer_0) (cl-defgeneric jm_getAllBinaryTiledLayer_0 (this)))
(cl-defmethod jm_getAllBinaryTiledLayer_0 ((this GeographicMapInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getAllBinaryTiledLayer")))

    
(unless (fboundp 'jm_getCellPositionsAt_3) (cl-defgeneric jm_getCellPositionsAt_3 (this p1 p2 p3)))
(cl-defmethod jm_getCellPositionsAt_3 ((this GeographicMapInterface) l_layer l_currentCellPositionArray l_cellPositionArray)
  (JR.throw (JR.newException "AbstractMethodError" "getCellPositionsAt")))

    
(unless (fboundp 'jm_getCellPositionAtXY_2) (cl-defgeneric jm_getCellPositionAtXY_2 (this p1 p2)))
(cl-defmethod jm_getCellPositionAtXY_2 ((this GeographicMapInterface) l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "getCellPositionAtXY")))

    
(unless (fboundp 'jm_getCellPositionAtXYNoThrow_2) (cl-defgeneric jm_getCellPositionAtXYNoThrow_2 (this p1 p2)))
(cl-defmethod jm_getCellPositionAtXYNoThrow_2 ((this GeographicMapInterface) l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "getCellPositionAtXYNoThrow")))

    
(unless (fboundp 'jm_getCellTypeFromMapCellTypeInt_1) (cl-defgeneric jm_getCellTypeFromMapCellTypeInt_1 (this p1)))
(cl-defmethod jm_getCellTypeFromMapCellTypeInt_1 ((this GeographicMapInterface) l_cellTypeId)
  (JR.throw (JR.newException "AbstractMethodError" "getCellTypeFromMapCellTypeInt")))

    
(unless (fboundp 'jm_getCellTypeAtXY_2) (cl-defgeneric jm_getCellTypeAtXY_2 (this p1 p2)))
(cl-defmethod jm_getCellTypeAtXY_2 ((this GeographicMapInterface) l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "getCellTypeAtXY")))

    
(unless (fboundp 'jm_getCellTypeAt_1) (cl-defgeneric jm_getCellTypeAt_1 (this p1)))
(cl-defmethod jm_getCellTypeAt_1 ((this GeographicMapInterface) l_geographicMapCellPosition)
  (JR.throw (JR.newException "AbstractMethodError" "getCellTypeAt")))

    
(unless (fboundp 'jm_getGeographicMapCellPositionFactory_0) (cl-defgeneric jm_getGeographicMapCellPositionFactory_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionFactory_0 ((this GeographicMapInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGeographicMapCellPositionFactory")))

    
(unless (fboundp 'jm_getGeographicMapCellPositionFactoryInterface_0) (cl-defgeneric jm_getGeographicMapCellPositionFactoryInterface_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionFactoryInterface_0 ((this GeographicMapInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGeographicMapCellPositionFactoryInterface")))

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (cl-defgeneric jm_getForegroundBasicColor_0 (this)))
(cl-defmethod jm_getForegroundBasicColor_0 ((this GeographicMapInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getForegroundBasicColor")))

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (cl-defgeneric jm_getBackgroundBasicColor_0 (this)))
(cl-defmethod jm_getBackgroundBasicColor_0 ((this GeographicMapInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getBackgroundBasicColor")))


(JR.classPackage "GeographicMapInterface" "org.allbinary.media.graphics.geography.map")

