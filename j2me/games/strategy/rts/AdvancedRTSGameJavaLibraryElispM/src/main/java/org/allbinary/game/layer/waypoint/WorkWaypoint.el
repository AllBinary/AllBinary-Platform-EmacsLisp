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
;;;; package org.allbinary.game.layer.waypoint

(defclass WorkWaypoint (Waypoint)
  ())

(defvar WorkWaypoint.jcell_ID :jnone)
(defun WorkWaypoint.jstatic_ID ()
  (when (eq WorkWaypoint.jcell_ID :jnone) (setq WorkWaypoint.jcell_ID nil) (setq WorkWaypoint.jcell_ID (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 25)))
  WorkWaypoint.jcell_ID)
(defun WorkWaypoint.jset_ID (value) (setq WorkWaypoint.jcell_ID value))
(gv-define-simple-setter WorkWaypoint.jstatic_ID WorkWaypoint.jset_ID)

    
(defun WorkWaypoint.jnew_1 (l_ownerLayer)
  (let ((this (make-instance 'WorkWaypoint)))
    (WorkWaypoint.jinit_1 this l_ownerLayer)
    this))

(defun WorkWaypoint.jinit_1 (this l_ownerLayer)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Waypoint" 2 this l_ownerLayer (WorkSound.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this WorkWaypoint) l_unitLayer)
  (if (or (and l_unitLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'UnitLayer) (not (JR.instanceOf l_unitLayer 'UnitLayer)))) (cl-call-next-method)
  (let (l_size l_occupyList l_outOfResources l_geologicalGeographicMapCellPosition l_geologicalResource l_maxResourceLoad l_index l_waypointInfoHudPaintable l_unitWaypointBehavior l_rtsLayer)
    (cl-block jreturn
        (if (not (eq (aref (jm_getGroupInterface_0 l_unitLayer) 0) (aref (jm_getGroupInterface_0 (JR.lexicalField this 'f_ownerLayer)) 0)))
            (progn
            (cl-return-from jreturn)))
        (setf l_size (jm_size_0 (jm_getConnectedWaypointList_0 this)))
        (if (> l_size 0)
            (progn
            (setf l_occupyList (jm_getOccupyingGeographicMapCellPositionList_0 (jm_getGeographicMapCellPositionArea_0 (JR.lexicalField this 'f_ownerLayer))))
            (setf l_outOfResources t)
            (setf l_geologicalGeographicMapCellPosition nil)
            (setf l_geologicalResource nil)
            (progn
                (setf l_index (jm_size_0 l_occupyList))
                (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                    (cl-block jcontinue
                (setf l_geologicalGeographicMapCellPosition (jm_get_1 l_occupyList l_index))
                (setf l_geologicalResource (jm_getGeologicalResource_0 l_geologicalGeographicMapCellPosition))
                (if (>= (jm_getTotal_0 l_geologicalResource) 1)
                    (progn
                    (setf l_outOfResources nil)
                    (setf l_maxResourceLoad (JR.i32 (jm_getMaxResourceLoad_0 l_unitLayer)))
                    (jm_remove_1 l_geologicalResource l_maxResourceLoad)
                    (jm_setLoad_1 l_unitLayer l_maxResourceLoad)))))))
            (setf l_waypointInfoHudPaintable (jm_getHudPaintable_0 (JR.lexicalField this 'f_ownerLayer)))
            (if (eq (JR.lexicalField this 'f_ownerLayer) (jm_getRtsLayer_0 l_waypointInfoHudPaintable))
                (progn
                (jm_updateSelectionInfo_0 l_waypointInfoHudPaintable)))
            (if (not l_outOfResources)
                (progn
                (setf l_unitWaypointBehavior (jm_getWaypointBehavior_0 l_unitLayer))
                (setf l_rtsLayer nil)
                (cl-block jbreak (while (> (jm_size_0 (jm_getConnectedWaypointList_0 this)) 0)
                        (cl-block jcontinue
                    (setf l_rtsLayer (jm_get_1 (jm_getConnectedWaypointList_0 this) 0))
                    (if (jm_isDestroyed_0 l_rtsLayer)
                        (progn
                        (jm_remove_1 (jm_getConnectedWaypointList_0 this) l_rtsLayer))
                        (progn
                        (jm_insertWaypoint_2 l_unitWaypointBehavior 0 l_rtsLayer)
                        (cl-return-from jbreak))))))))))))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this WorkWaypoint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 2))))
(JR.inheritStatics "WorkWaypoint" "Waypoint")


(JR.classPackage "WorkWaypoint" "org.allbinary.game.layer.waypoint")

