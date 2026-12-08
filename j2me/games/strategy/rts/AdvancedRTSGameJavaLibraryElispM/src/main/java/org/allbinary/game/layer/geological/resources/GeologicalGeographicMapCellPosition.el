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

(defclass GeologicalGeographicMapCellPosition (GeographicMapCellPosition)
  ((f_geologicalResource :initform nil)))

    
(defun GeologicalGeographicMapCellPosition.jnew_7 (l_column l_row l_columns l_rows l_width l_height l_geologicalResource)
  (let ((this (make-instance 'GeologicalGeographicMapCellPosition)))
    (GeologicalGeographicMapCellPosition.jinit_7 this l_column l_row l_columns l_rows l_width l_height l_geologicalResource)
    this))

(defun GeologicalGeographicMapCellPosition.jinit_7 (this l_column l_row l_columns l_rows l_width l_height l_geologicalResource)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GeographicMapCellPosition" 6 this l_column l_row l_columns l_rows l_width l_height)
     nil)
        (setf (JR.lexicalField this 'f_geologicalResource) l_geologicalResource)))
  this)

    
(unless (fboundp 'jm_getGeologicalResource_0) (cl-defgeneric jm_getGeologicalResource_0 (this)))
(cl-defmethod jm_getGeologicalResource_0 ((this GeologicalGeographicMapCellPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_geologicalResource)))))
(JR.inheritStatics "GeologicalGeographicMapCellPosition" "GeographicMapCellPosition")


(JR.classPackage "GeologicalGeographicMapCellPosition" "org.allbinary.game.layer.geological.resources")

