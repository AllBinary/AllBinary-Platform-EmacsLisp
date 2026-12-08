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
;;;; package org.allbinary.graphics.j2me.workarea.tools

(defclass PointsDomUtil (JObject)
  ((f_LINES :initform nil)
   (f_POINTONE :initform nil)
   (f_POINTTWO :initform nil)
   (f_ROTATEDPOINTONE :initform nil)
   (f_ROTATEDPOINTTWO :initform nil)
   (f_LINE :initform nil)))

(defvar PointsDomUtil.jcell_instance :jnone)
(defun PointsDomUtil.jstatic_instance ()
  (when (eq PointsDomUtil.jcell_instance :jnone) (setq PointsDomUtil.jcell_instance nil) (setq PointsDomUtil.jcell_instance (PointsDomUtil.jnew_0)))
  PointsDomUtil.jcell_instance)
(defun PointsDomUtil.jset_instance (value) (setq PointsDomUtil.jcell_instance value))
(gv-define-simple-setter PointsDomUtil.jstatic_instance PointsDomUtil.jset_instance)

(defun PointsDomUtil.jnew_0 ()
  (let ((this (make-instance 'PointsDomUtil)))
    (PointsDomUtil.jinit_0 this)
    this))

(defun PointsDomUtil.jinit_0 (this)
    (setf (slot-value this 'f_LINES) "lines")
    (setf (slot-value this 'f_POINTONE) "pointOne")
    (setf (slot-value this 'f_POINTTWO) "pointTwo")
    (setf (slot-value this 'f_ROTATEDPOINTONE) "rotatedPointOne")
    (setf (slot-value this 'f_ROTATEDPOINTTWO) "rotatedPointTwo")
    (setf (slot-value this 'f_LINE) "line")
  this)

    
(defun PointsDomUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PointsDomUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_toDom_2) (cl-defgeneric jm_toDom_2 (this p1 p2)))
(cl-defmethod jm_toDom_2 ((this PointsDomUtil) l_canvasDom l_pointVector)
  (let (l_tempPointVector l_document l_linesNode l_size2 l_size l_firstPoint l_rotatedFirstPoint l_index l_lineNode l_rotatedSecondPoint l_secondPoint l_pointOneNode l_pointTwoNode l_rotatedPointOneNode l_rotatedPointTwoNode)
    (cl-block jreturn
        (setf l_tempPointVector (jm_doTransforms_3 (PointsUtil.jm_getInstance_0) l_pointVector (jm_getAngle_0 l_canvasDom) (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_getWidth_0 (jm_getDimension_0 l_canvasDom)) (jm_getHeight_0 (jm_getDimension_0 l_canvasDom)))))
        (setf l_document (WorkAreaJPanel.jm_getDocument_0))
        (setf l_linesNode (jm_createElement_1 l_document (JR.lexicalField this 'f_LINES)))
        (setf l_size2 (jm_size_0 l_tempPointVector))
        (setf l_size (jm_size_0 l_pointVector))
        (setf l_firstPoint nil)
        (setf l_rotatedFirstPoint nil)
        (setf l_index 0)
        (if (and (< l_index l_size) (< l_index l_size2))
            (progn
            (setf l_rotatedFirstPoint (jm_get_1 l_tempPointVector l_index))
            (setf l_firstPoint (jm_get_1 l_pointVector l_index))
            (setf l_index (JR.i32 (+ l_index 1)))))
        (cl-block jbreak (while (and (< l_index l_size) (< l_index l_size2))
                (cl-block jcontinue
            (setf l_lineNode (jm_createElement_1 l_document (JR.lexicalField this 'f_LINE)))
            (setf l_rotatedSecondPoint (jm_get_1 l_tempPointVector l_index))
            (setf l_secondPoint (jm_get_1 l_pointVector l_index))
            (setf l_pointOneNode (jm_getPointNode_2 this l_firstPoint (JR.lexicalField this 'f_POINTONE)))
            (setf l_pointTwoNode (jm_getPointNode_2 this l_secondPoint (JR.lexicalField this 'f_POINTTWO)))
            (setf l_rotatedPointOneNode (jm_getPointNode_2 this l_rotatedFirstPoint (JR.lexicalField this 'f_ROTATEDPOINTONE)))
            (setf l_rotatedPointTwoNode (jm_getPointNode_2 this l_rotatedSecondPoint (JR.lexicalField this 'f_ROTATEDPOINTTWO)))
            (jm_appendChild_1 l_lineNode l_pointOneNode)
            (jm_appendChild_1 l_lineNode l_pointTwoNode)
            (jm_appendChild_1 l_lineNode l_rotatedPointOneNode)
            (jm_appendChild_1 l_lineNode l_rotatedPointTwoNode)
            (setf l_firstPoint l_secondPoint)
            (setf l_rotatedFirstPoint l_rotatedSecondPoint)
            (jm_appendChild_1 l_linesNode l_lineNode)
            (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_linesNode))))

    
(unless (fboundp 'jm_getPointNode_2) (cl-defgeneric jm_getPointNode_2 (this p1 p2)))
(cl-defmethod jm_getPointNode_2 ((this PointsDomUtil) l_point l_pointName)
  (let (l_document l_pointNode l_xNode l_xTextNode l_yNode l_yTextNode)
    (cl-block jreturn
        (setf l_document (WorkAreaJPanel.jm_getDocument_0))
        (setf l_pointNode (jm_createElement_1 l_document l_pointName))
        (setf l_xNode (jm_createElement_1 l_document (slot-value (PositionStrings.jm_getInstance_0) 'f_X)))
        (setf l_xTextNode (jm_createTextNode_1 l_document (JR.str (jm_getX_0 l_point))))
        (jm_appendChild_1 l_xNode l_xTextNode)
        (setf l_yNode (jm_createElement_1 l_document (slot-value (PositionStrings.jm_getInstance_0) 'f_Y)))
        (setf l_yTextNode (jm_createTextNode_1 l_document (JR.str (jm_getY_0 l_point))))
        (jm_appendChild_1 l_yNode l_yTextNode)
        (jm_appendChild_1 l_pointNode l_xNode)
        (jm_appendChild_1 l_pointNode l_yNode)
        (cl-return-from jreturn l_pointNode))))


(JR.classPackage "PointsDomUtil" "org.allbinary.graphics.j2me.workarea.tools")

