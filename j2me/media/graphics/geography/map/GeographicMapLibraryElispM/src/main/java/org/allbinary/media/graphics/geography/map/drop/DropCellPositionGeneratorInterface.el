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

(defclass DropCellPositionGeneratorInterface (JObject)
  ())

(defun DropCellPositionGeneratorInterface.jnew_0 ()
  (let ((this (make-instance 'DropCellPositionGeneratorInterface)))
    (DropCellPositionGeneratorInterface.jinit_0 this)
    this))

(defun DropCellPositionGeneratorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this DropCellPositionGeneratorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this DropCellPositionGeneratorInterface) l_allBinaryGameLayerManager l_geographicMapInterface)
  (JR.throw (JR.newException "AbstractMethodError" "update")))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this DropCellPositionGeneratorInterface) l_allBinaryLayerManager)
  (JR.throw (JR.newException "AbstractMethodError" "processTick")))

    
(unless (fboundp 'jm_isDropAllowedAt_1) (cl-defgeneric jm_isDropAllowedAt_1 (this p1)))
(cl-defmethod jm_isDropAllowedAt_1 ((this DropCellPositionGeneratorInterface) l_geographicMapCellPosition)
  (JR.throw (JR.newException "AbstractMethodError" "isDropAllowedAt")))


(JR.classPackage "DropCellPositionGeneratorInterface" "org.allbinary.media.graphics.geography.map.drop")

