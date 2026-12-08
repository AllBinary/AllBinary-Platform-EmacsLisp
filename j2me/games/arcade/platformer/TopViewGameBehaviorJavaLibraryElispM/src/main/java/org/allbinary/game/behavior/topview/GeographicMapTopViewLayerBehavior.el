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
;;;; package org.allbinary.game.behavior.topview

(defclass GeographicMapTopViewLayerBehavior (TopViewGameLayerBehavior)
  ())

    
(defun GeographicMapTopViewLayerBehavior.jnew_1 (l_maxGravityActionIndex)
  (let ((this (make-instance 'GeographicMapTopViewLayerBehavior)))
    (GeographicMapTopViewLayerBehavior.jinit_1 this l_maxGravityActionIndex)
    this))

(defun GeographicMapTopViewLayerBehavior.jinit_1 (this l_maxGravityActionIndex)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TopViewGameLayerBehavior" 1 this l_maxGravityActionIndex) nil)))
  this)

    
(unless (fboundp 'jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6) (cl-defgeneric jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 ((this GeographicMapTopViewLayerBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_velocityProperties l_layer l_x l_y)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5) (cl-defgeneric jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 ((this GeographicMapTopViewLayerBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition l_velocityProperties l_layer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5) (cl-defgeneric jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 ((this GeographicMapTopViewLayerBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPositionList l_velocityProperties l_layer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))

    
(unless (fboundp 'jm_gravity_4) (cl-defgeneric jm_gravity_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_gravity_4 ((this GeographicMapTopViewLayerBehavior) l_velocityProperties l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_left_4) (cl-defgeneric jm_left_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_left_4 ((this GeographicMapTopViewLayerBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_velocityProperties l_layer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_move_6) (cl-defgeneric jm_move_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_move_6 ((this GeographicMapTopViewLayerBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_velocityProperties l_layer l_x l_y)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_moveAndLand_7) (cl-defgeneric jm_moveAndLand_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_moveAndLand_7 ((this GeographicMapTopViewLayerBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition l_velocityProperties l_layer l_x l_y)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_right_4) (cl-defgeneric jm_right_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_right_4 ((this GeographicMapTopViewLayerBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_velocityProperties l_layer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_hasSolidBlock_2) (cl-defgeneric jm_hasSolidBlock_2 (this p1 p2)))
(cl-defmethod jm_hasSolidBlock_2 ((this GeographicMapTopViewLayerBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray)
  (let (l_size l_basicTopViewGeographicMapCellTypeFactory l_index)
    (cl-block jreturn
        (setf l_size (length l_geographicMapInterfaceArray))
        (setf l_basicTopViewGeographicMapCellTypeFactory nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_basicTopViewGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 (aref l_geographicMapInterfaceArray l_index)))
            (if (jm_isType_1 (slot-value l_basicTopViewGeographicMapCellTypeFactory 'f_BLOCK_CELL_TYPE) (aref l_geographicMapCellTypeArray l_index))
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isOffMap_2) (cl-defgeneric jm_isOffMap_2 (this p1 p2)))
(cl-defmethod jm_isOffMap_2 ((this GeographicMapTopViewLayerBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray)
  (let (l_size l_basicTopViewGeographicMapCellTypeFactory l_index)
    (cl-block jreturn
        (setf l_size (length l_geographicMapInterfaceArray))
        (setf l_basicTopViewGeographicMapCellTypeFactory nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_basicTopViewGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 (aref l_geographicMapInterfaceArray l_index)))
            (if (jm_isType_1 (slot-value l_basicTopViewGeographicMapCellTypeFactory 'f_OFF_MAP_CELL_TYPE) (aref l_geographicMapCellTypeArray l_index))
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))
(JR.inheritStatics "GeographicMapTopViewLayerBehavior" "TopViewGameLayerBehavior")


(JR.classPackage "GeographicMapTopViewLayerBehavior" "org.allbinary.game.behavior.topview")

