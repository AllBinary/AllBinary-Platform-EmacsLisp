;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass PathAnimation (Animation)
  ((f_logUtil :initform nil)
   (f_linePathAnimation :initform nil)
   (f_pathFindingLayer :initform nil)
   (f_allBinaryGameLayerManagerP :initform nil)
   (f_startColor :initform nil)
   (f_middleColor :initform nil)
   (f_endColor :initform nil)))

    
(defun PathAnimation.jnew_2 (l_pathFindingLayer l_linePathAnimation)
  (let ((this (make-instance 'PathAnimation)))
    (PathAnimation.jinit_2 this l_pathFindingLayer l_linePathAnimation)
    this))

(defun PathAnimation.jinit_2 (this l_pathFindingLayer l_linePathAnimation)
  (JR.superInit "Animation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_allBinaryGameLayerManagerP) (AllBinaryGameLayerManager.jm_getNullInstance_0))
    (setf (slot-value this 'f_startColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))
    (setf (slot-value this 'f_middleColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLUE))
    (setf (slot-value this 'f_endColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pathFindingLayer) l_pathFindingLayer)
        (setf (JR.lexicalField this 'f_linePathAnimation) l_linePathAnimation)))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this PathAnimation) l_allBinaryGameLayerManager)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allBinaryGameLayerManagerP) l_allBinaryGameLayerManager))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this PathAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this PathAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_waypointBehaviorBase l_geographicMapCellHistory l_list l_size l_geographicMapCompositeInterface l_geographicMapInterface l_tiledLayer l_geographicMapCellPosition l_nextPoint l_point l_start l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_waypointBehaviorBase (jm_getWaypointBehavior_0 (JR.lexicalField this 'f_pathFindingLayer)))
            (if (not (null l_waypointBehaviorBase))
                (progn
                (setf l_geographicMapCellHistory (jm_getCurrentGeographicMapCellHistory_0 l_waypointBehaviorBase))
                (setf l_list (jm_getTracked_0 l_geographicMapCellHistory))
                (setf l_size (jm_size_0 l_list))
                (if (> l_size 0)
                    (progn
                    (setf l_geographicMapCompositeInterface (JR.lexicalField this 'f_allBinaryGameLayerManagerP))
                    (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
                    (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
                    (setf l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                    (setf l_nextPoint nil)
                    (setf l_point nil)
                    (setf l_start (JR.i32 (- l_size 2)))
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index (JR.i32 (- l_size 1)))
                            (cl-block jcontinue
                        (if (= l_index l_start)
                            (progn
                            (jm_setBasicColorP_1 this (JR.lexicalField this 'f_startColor))
                            (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this)))
                            (if (jm_isVisited_1 l_geographicMapCellHistory l_geographicMapCellPosition)
                            (progn
                            (jm_setBasicColorP_1 this (JR.lexicalField this 'f_endColor))
                            (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this)))
                            (progn
                            (jm_setBasicColorP_1 this (JR.lexicalField this 'f_middleColor))
                            (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this)))))
                        (setf l_geographicMapCellPosition (jm_get_1 l_list l_index))
                        (setf l_point (jm_getMidPoint_0 l_geographicMapCellPosition))
                        (setf l_geographicMapCellPosition (jm_get_1 l_list (JR.i32 (+ l_index 1))))
                        (setf l_nextPoint (jm_getMidPoint_0 l_geographicMapCellPosition))
                        (jm_paint_4 (JR.lexicalField this 'f_linePathAnimation) l_graphics l_point l_nextPoint l_tiledLayer))
                            (setf l_index (JR.i32 (+ l_index 1))))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Cleared Target" this (slot-value (CanvasStrings.jm_getInstance_0) 'f_PAINT)))) (t (signal (car jcaught) (cdr jcaught))))))))))
(JR.inheritStatics "PathAnimation" "Animation")


(JR.classPackage "PathAnimation" "org.allbinary.game.layer")

