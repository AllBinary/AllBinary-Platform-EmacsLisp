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
;;;; package org.allbinary.media.graphics.geography.map.drop

(defclass AnyRandomDropCellPositionGenerator (BaseDropCellPositionGenerator)
  ((f_list :initform nil)
   (f_geographicMapInterface :initform nil)))

(defun AnyRandomDropCellPositionGenerator.jnew_0 ()
  (let ((this (make-instance 'AnyRandomDropCellPositionGenerator)))
    (AnyRandomDropCellPositionGenerator.jinit_0 this)
    this))

(defun AnyRandomDropCellPositionGenerator.jinit_0 (this)
  (JR.superInit "BaseDropCellPositionGenerator" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_geographicMapInterface) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
  this)

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this AnyRandomDropCellPositionGenerator) l_allBinaryGameLayerManager l_geographicMapInterface)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager))) (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let (l_basicGeographicMapCellPositionFactory l_randomFactory l_tiledLayer l_total l_randomColumn l_randomRow l_geographicMapCellPosition l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapInterface) l_geographicMapInterface)
        (setf l_basicGeographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface))
        (setf l_randomFactory (MyRandomFactory.jm_getInstance_0))
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf l_total (JR.i32 (* (jm_getColumns_0 l_tiledLayer) (jm_getRows_0 l_tiledLayer))))
        (setf l_randomColumn 0)
        (setf l_randomRow 0)
        (setf l_geographicMapCellPosition nil)
        (progn
            (setf l_index l_total)
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_randomColumn (jm_getAbsoluteNextInt_1 l_randomFactory (jm_getColumns_0 l_tiledLayer)))
            (setf l_randomRow (jm_getAbsoluteNextInt_1 l_randomFactory (jm_getRows_0 l_tiledLayer)))
            (setf l_geographicMapCellPosition (jm_getAt_2 l_basicGeographicMapCellPositionFactory l_randomColumn l_randomRow))
            (if (jm_isDropAllowedAt_1 this l_geographicMapCellPosition)
                (progn
                (jm_add_1 (JR.lexicalField this 'f_list) l_geographicMapCellPosition)))))))))))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this AnyRandomDropCellPositionGenerator) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))
(JR.inheritStatics "AnyRandomDropCellPositionGenerator" "BaseDropCellPositionGenerator")


(JR.classPackage "AnyRandomDropCellPositionGenerator" "org.allbinary.media.graphics.geography.map.drop")

