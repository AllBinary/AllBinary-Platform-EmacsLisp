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
;;;; package org.allbinary.game.behavior.topview.placement

(defclass TileMapPlacementVisitor (JObject)
  ())

(defun TileMapPlacementVisitor.jnew_0 ()
  (let ((this (make-instance 'TileMapPlacementVisitor)))
    (TileMapPlacementVisitor.jinit_0 this)
    this))

(defun TileMapPlacementVisitor.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_visit_2) (cl-defgeneric jm_visit_2 (this p1 p2)))
(cl-defmethod jm_visit_2 ((this TileMapPlacementVisitor) l_lastMap l_mapData)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "TileMapPlacementVisitor" "org.allbinary.game.behavior.topview.placement")

