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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(defclass PathFindingNode (JObject)
  ((f_parent :initform nil)
   (f_geographicMapCellPosition :initform nil)))

    
(defun PathFindingNode.jnew_2 (l_parent l_geographicMapCellPosition)
  (let ((this (make-instance 'PathFindingNode)))
    (PathFindingNode.jinit_2 this l_parent l_geographicMapCellPosition)
    this))

(defun PathFindingNode.jinit_2 (this l_parent l_geographicMapCellPosition)
    (setf (slot-value this 'f_parent) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
    (setf (slot-value this 'f_geographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_parent) l_parent)
        (jm_setGeographicMapCellPositionP_1 this l_geographicMapCellPosition)
        (if (eq (JR.lexicalField this 'f_geographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (JR.throw (JR.newException "Exception" "No GeographicMapCellPosition"))))))
  this)

    
(unless (fboundp 'jm_getParentP_0) (cl-defgeneric jm_getParentP_0 (this)))
(cl-defmethod jm_getParentP_0 ((this PathFindingNode))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_parent)))))

    
(unless (fboundp 'jm_setGeographicMapCellPositionP_1) (cl-defgeneric jm_setGeographicMapCellPositionP_1 (this p1)))
(cl-defmethod jm_setGeographicMapCellPositionP_1 ((this PathFindingNode) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapCellPosition) l_geographicMapCellPosition))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this PathFindingNode))
  (let (l_stringBuffer l_pathFindingNode)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.className this))
        (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))
        (jm_append_1 l_stringBuffer " Path: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_geographicMapCellPosition)))
        (setf l_pathFindingNode (jm_getParentP_0 this))
        (cl-block jbreak (while (not (null l_pathFindingNode))
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer (JR.toString (slot-value l_pathFindingNode 'f_geographicMapCellPosition)))
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
            (setf l_pathFindingNode (jm_getParentP_0 l_pathFindingNode)))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "PathFindingNode" "org.allbinary.media.graphics.geography.pathfinding")

