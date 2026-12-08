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
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.geological.resources

(defclass GeologicalGeographicMapCellPositionFactory (JObject)
  ((f_resourcePerMapCellType :initform nil)))

(JR.registerInterfaces (quote GeologicalGeographicMapCellPositionFactory) (quote (GeographicMapCellPositionFactoryInterface )))

    
(defun GeologicalGeographicMapCellPositionFactory.jnew_1 (l_resourcePerMapCellType)
  (let ((this (make-instance 'GeologicalGeographicMapCellPositionFactory)))
    (GeologicalGeographicMapCellPositionFactory.jinit_1 this l_resourcePerMapCellType)
    this))

(defun GeologicalGeographicMapCellPositionFactory.jinit_1 (this l_resourcePerMapCellType)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_resourcePerMapCellType) l_resourcePerMapCellType)))
  this)

    
(unless (fboundp 'jm_getInstance_7) (cl-defgeneric jm_getInstance_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_getInstance_7 ((this GeologicalGeographicMapCellPositionFactory) l_geographicMapInterface l_i_column l_i_row l_columns l_rows l_width l_height)
  (let (l_tiledLayer l_resources)
    (cl-block jreturn
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf l_resources (JR.i32 (+ (aref (JR.lexicalField this 'f_resourcePerMapCellType) (jm_getCell_2 l_tiledLayer l_i_column l_i_row)) (jm_getAbsoluteNextInt_1 (MyRandomFactory.jm_getInstance_0) 1000))))
        (cl-return-from jreturn (GeologicalGeographicMapCellPosition.jnew_7 l_i_column l_i_row l_columns l_rows l_width l_height (GeologicalResource.jnew_1 l_resources))))))
(JR.inheritStatics "GeologicalGeographicMapCellPositionFactory" "GeographicMapCellPositionFactoryInterface")


(JR.classPackage "GeologicalGeographicMapCellPositionFactory" "org.allbinary.game.layer.geological.resources")

