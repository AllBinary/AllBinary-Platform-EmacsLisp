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
;;;; package org.allbinary.game.media.graphics.geography.map.racetrack

(defclass SimplePathFinderGraphVisitorFactory (PathFinderGraphVisitorFactoryBase)
  ((f_edgeMinimum :initform 0)
   (f_minPathWeight :initform 0)
   (f_maxPathWeight :initform 0)))

    
(defun SimplePathFinderGraphVisitorFactory.jnew_3 (l_edgeMinimum l_minPathWeight l_maxPathWeight)
  (let ((this (make-instance 'SimplePathFinderGraphVisitorFactory)))
    (SimplePathFinderGraphVisitorFactory.jinit_3 this l_edgeMinimum l_minPathWeight l_maxPathWeight)
    this))

(defun SimplePathFinderGraphVisitorFactory.jinit_3 (this l_edgeMinimum l_minPathWeight l_maxPathWeight)
  (JR.superInit "PathFinderGraphVisitorFactoryBase" 0 this)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_edgeMinimum) l_edgeMinimum)
        (setf (JR.lexicalField this 'f_minPathWeight) l_minPathWeight)
        (setf (JR.lexicalField this 'f_maxPathWeight) l_maxPathWeight)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this SimplePathFinderGraphVisitorFactory) l_geographicMapInterface)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasePathFinderGraphVisitor.jnew_4 l_geographicMapInterface (JR.lexicalField this 'f_edgeMinimum) (JR.lexicalField this 'f_minPathWeight) (JR.lexicalField this 'f_maxPathWeight)))))))
(JR.inheritStatics "SimplePathFinderGraphVisitorFactory" "PathFinderGraphVisitorFactoryBase")


(JR.classPackage "SimplePathFinderGraphVisitorFactory" "org.allbinary.game.media.graphics.geography.map.racetrack")

