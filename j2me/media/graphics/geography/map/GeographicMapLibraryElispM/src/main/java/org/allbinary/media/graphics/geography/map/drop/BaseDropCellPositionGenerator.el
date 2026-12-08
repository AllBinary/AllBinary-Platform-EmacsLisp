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

(defclass BaseDropCellPositionGenerator (JObject)
  ())

(JR.registerInterfaces (quote BaseDropCellPositionGenerator) (quote (DropCellPositionGeneratorInterface )))

(defun BaseDropCellPositionGenerator.jnew_0 ()
  (let ((this (make-instance 'BaseDropCellPositionGenerator)))
    (BaseDropCellPositionGenerator.jinit_0 this)
    this))

(defun BaseDropCellPositionGenerator.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BaseDropCellPositionGenerator))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.className this)))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this BaseDropCellPositionGenerator) l_allBinaryGameLayerManager l_geographicMapInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isDropAllowedAt_1) (cl-defgeneric jm_isDropAllowedAt_1 (this p1)))
(cl-defmethod jm_isDropAllowedAt_1 ((this BaseDropCellPositionGenerator) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this BaseDropCellPositionGenerator) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "BaseDropCellPositionGenerator" "DropCellPositionGeneratorInterface")


(JR.classPackage "BaseDropCellPositionGenerator" "org.allbinary.media.graphics.geography.map.drop")

