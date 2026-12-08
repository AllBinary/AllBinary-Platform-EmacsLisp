;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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

(defclass GeologicalGeographicMapCellPositionFactoryInitVisitor (JObject)
  ())

(JR.registerInterfaces (quote GeologicalGeographicMapCellPositionFactoryInitVisitor) (quote (GeographicMapCellPositionFactoryInitVisitorInterface )))

(defun GeologicalGeographicMapCellPositionFactoryInitVisitor.jnew_0 ()
  (let ((this (make-instance 'GeologicalGeographicMapCellPositionFactoryInitVisitor)))
    (GeologicalGeographicMapCellPositionFactoryInitVisitor.jinit_0 this)
    this))

(defun GeologicalGeographicMapCellPositionFactoryInitVisitor.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_visit_2) (cl-defgeneric jm_visit_2 (this p1 p2)))
(cl-defmethod jm_visit_2 ((this GeologicalGeographicMapCellPositionFactoryInitVisitor) l_tiledLayer l_cellPosition)
  (let (l_geologicalGeographicMapCellPosition)
    (cl-block jreturn
        (setf l_geologicalGeographicMapCellPosition l_cellPosition)
        (jm_init_0 (jm_getGeologicalResource_0 l_geologicalGeographicMapCellPosition)))))
(JR.inheritStatics "GeologicalGeographicMapCellPositionFactoryInitVisitor" "GeographicMapCellPositionFactoryInitVisitorInterface")


(JR.classPackage "GeologicalGeographicMapCellPositionFactoryInitVisitor" "org.allbinary.game.layer.geological.resources")

