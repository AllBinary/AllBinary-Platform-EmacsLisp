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
;;;; package org.allbinary.game.layer

(defclass LayerPlacer (JObject)
  ((f_enumerationUtil :initform nil)
   (f_layerInterfaceVisitor :initform nil)
   (f_dimension :initform nil)))

    
(defun LayerPlacer.jnew_2 (l_layerInterfaceVisitor l_dimension)
  (let ((this (make-instance 'LayerPlacer)))
    (LayerPlacer.jinit_2 this l_layerInterfaceVisitor l_dimension)
    this))

(defun LayerPlacer.jinit_2 (this l_layerInterfaceVisitor l_dimension)
    (setf (slot-value this 'f_enumerationUtil) (EnumerationUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_layerInterfaceVisitor) l_layerInterfaceVisitor)
        (setf (JR.lexicalField this 'f_dimension) l_dimension)))
  this)

    
(unless (fboundp 'jm_processList_1) (cl-defgeneric jm_processList_1 (this p1)))
(cl-defmethod jm_processList_1 ((this LayerPlacer) l_list)
  (let (l_size l_layerPlacementInterface l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_list))
        (setf l_layerPlacementInterface nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_layerPlacementInterface (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_process_1 this l_layerPlacementInterface))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this LayerPlacer) l_layerPlacementInterface)
  (let (l_relativePoint l_layerInterfaceFactory l_hashtable l_enumeration l_point l_layerHashtable l_x l_y l_z l_layerInterface)
    (cl-block jreturn
        (setf l_relativePoint (jm_getPoint_1 this l_layerPlacementInterface))
        (setf l_layerInterfaceFactory (LayerInterfaceFactory.jm_getInstance_0))
        (setf l_hashtable (jm_getInstance_0 l_layerPlacementInterface))
        (setf l_enumeration (jm_keys_0 l_hashtable))
        (setf l_point nil)
        (setf l_layerHashtable nil)
        (setf l_x 0)
        (setf l_y 0)
        (setf l_z 0)
        (setf l_layerInterface nil)
        (cl-block jbreak (while (jm_hasMoreElements_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)
                (cl-block jcontinue
            (setf l_point (jm_nextElement_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration))
            (setf l_layerHashtable (jm_get_1 l_hashtable l_point))
            (setf l_x (JR.i32 (+ (jm_getX_0 l_point) (jm_getX_0 l_relativePoint))))
            (setf l_y (JR.i32 (+ (jm_getY_0 l_point) (jm_getY_0 l_relativePoint))))
            (setf l_z (JR.i32 (+ (jm_getZ_0 l_point) (jm_getZ_0 l_relativePoint))))
            (setf l_layerInterface (jm_getNexInstance_4 l_layerInterfaceFactory l_layerHashtable l_x l_y l_z))
            (jm_visit_1 (JR.lexicalField this 'f_layerInterfaceVisitor) l_layerInterface)))))))

    
(unless (fboundp 'jm_getPoint_1) (cl-defgeneric jm_getPoint_1 (this p1)))
(cl-defmethod jm_getPoint_1 ((this LayerPlacer) l_layerPlacementInterface)
  (let (l_pointFactory l_layerPlacementType l_width l_height l_x l_y)
    (cl-block jreturn
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (setf l_layerPlacementType (jm_getLayerType_0 l_layerPlacementInterface))
        (if (eq l_layerPlacementType (slot-value (LayerPlacementTypeFactory.jm_getInstance_0) 'f_MAP))
            (progn
            (setf l_width (jm_getWidth_0 l_layerPlacementInterface))
            (setf l_height (jm_getHeight_0 l_layerPlacementInterface))
            (setf l_x (JR.idiv (JR.i32 (- (jm_getX_0 (JR.lexicalField this 'f_dimension)) l_width)) 2))
            (setf l_y (JR.idiv (JR.i32 (- (jm_getY_0 (JR.lexicalField this 'f_dimension)) l_height)) 2))
            (cl-return-from jreturn (jm_createXY_2 l_pointFactory l_x l_y)))
            (if (eq l_layerPlacementType (slot-value (LayerPlacementTypeFactory.jm_getInstance_0) 'f_UP))
            (progn
            (setf l_width (jm_getWidth_0 l_layerPlacementInterface))
            (setf l_height (jm_getHeight_0 l_layerPlacementInterface))
            (setf l_x (JR.idiv (JR.i32 (- (jm_getX_0 (JR.lexicalField this 'f_dimension)) l_width)) 2))
            (setf l_y (JR.i32 (- l_height)))
            (cl-return-from jreturn (jm_createXY_2 l_pointFactory l_x l_y)))
            (progn
            (JR.throw (JR.newException "Exception" "PlacementType Not Recognized"))))))))


(JR.classPackage "LayerPlacer" "org.allbinary.game.layer")

