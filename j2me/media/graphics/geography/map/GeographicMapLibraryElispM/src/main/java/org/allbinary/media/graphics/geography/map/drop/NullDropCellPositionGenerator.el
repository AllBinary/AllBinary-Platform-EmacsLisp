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

(defclass NullDropCellPositionGenerator (BaseDropCellPositionGenerator)
  ())

(defvar NullDropCellPositionGenerator.jcell_instance :jnone)
(defun NullDropCellPositionGenerator.jstatic_instance ()
  (when (eq NullDropCellPositionGenerator.jcell_instance :jnone) (setq NullDropCellPositionGenerator.jcell_instance nil) (setq NullDropCellPositionGenerator.jcell_instance (NullDropCellPositionGenerator.jnew_0)))
  NullDropCellPositionGenerator.jcell_instance)
(defun NullDropCellPositionGenerator.jset_instance (value) (setq NullDropCellPositionGenerator.jcell_instance value))
(gv-define-simple-setter NullDropCellPositionGenerator.jstatic_instance NullDropCellPositionGenerator.jset_instance)

(defun NullDropCellPositionGenerator.jnew_0 ()
  (let ((this (make-instance 'NullDropCellPositionGenerator)))
    (NullDropCellPositionGenerator.jinit_0 this)
    this))

(defun NullDropCellPositionGenerator.jinit_0 (this)
  (JR.superInit "BaseDropCellPositionGenerator" 0 this)
  this)

    
(defun NullDropCellPositionGenerator.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullDropCellPositionGenerator.jstatic_instance)))))
(JR.inheritStatics "NullDropCellPositionGenerator" "BaseDropCellPositionGenerator")


(JR.classPackage "NullDropCellPositionGenerator" "org.allbinary.media.graphics.geography.map.drop")

