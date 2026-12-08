;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass PathGeneratorInterface (JObject)
  ())

(defun PathGeneratorInterface.jnew_0 ()
  (let ((this (make-instance 'PathGeneratorInterface)))
    (PathGeneratorInterface.jinit_0 this)
    this))

(defun PathGeneratorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_createList_4) (cl-defgeneric jm_createList_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createList_4 ((this PathGeneratorInterface) l_geographicMapInterface l_geographicMapCellHistory l_pathFindingInfo l_totalPaths)
  (JR.throw (JR.newException "AbstractMethodError" "createList")))


(JR.classPackage "PathGeneratorInterface" "org.allbinary.media.graphics.geography.pathfinding")

